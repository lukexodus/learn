## Continuous Integration Infrastructure for Robotics


### Overview

**Continuous Integration (CI)** is the practice of automatically building, testing, and analyzing every proposed change to a shared codebase so that integration defects are detected within minutes or hours of introduction. **Continuous Integration Infrastructure** is the collection of servers, runners, build systems, simulators, hardware rigs, artifact stores, and orchestration logic that makes this automation possible.

Robotics CI is materially harder than web or enterprise CI for several reasons:

- **Cyber-physical coupling**: correctness depends on sensors, actuators, timing, and the physical world, none of which exist in a generic cloud runner.
- **Heterogeneous targets**: code must run on x86 development machines, ARM single-board computers, embedded microcontrollers, and GPU-accelerated modules (for example, NVIDIA Jetson).
- **Simulation dependence**: much verification occurs in physics simulators that are computationally heavy, sometimes GPU-bound, and only approximately faithful to reality.
- **Nondeterminism**: thread scheduling, sensor noise, physics-engine numerics, and network timing produce run-to-run variation.
- **Large artifacts**: sensor logs (rosbags, MCAP), maps, neural network weights, and simulation worlds are large and version-sensitive.
- **Expensive, scarce hardware**: physical robots and hardware-in-the-loop (HIL) rigs are shared, stateful, and cannot be scaled elastically.
- **Safety implications**: failures can cause physical damage or injury, so test gating and evidence quality matter.

**Key Points**

- Robotics CI is typically organized as a **test pyramid across fidelity levels**: fast static and unit checks at the base, then component and integration tests, then simulation, then HIL, then field trials at the top. Cost, duration, and realism all increase up the pyramid while frequency decreases.
- The infrastructure goal is fast feedback for common changes and high-fidelity assurance for release candidates, with each change routed to the cheapest sufficient verification level.
- Reproducibility of the CI environment (pinned toolchains, container images, recorded configuration) is a prerequisite for trustworthy verdicts.

---

### Reference Architecture

A robotics CI system is best understood as a set of layers coordinated by an orchestrator.

```mermaid
flowchart TD
    DEV[Developer commit / PR] --> VCS[Version Control<br/>Git + LFS/DVC]
    VCS --> ORCH[CI Orchestrator<br/>GitHub Actions / GitLab CI / Jenkins / Buildkite]
    ORCH --> STATIC[Stage 1: Static analysis<br/>lint, format, type check]
    ORCH --> BUILD[Stage 2: Build<br/>containerized, cross-compile]
    BUILD --> UNIT[Stage 3: Unit + component tests]
    UNIT --> INTEG[Stage 4: Integration tests<br/>middleware in the loop]
    INTEG --> SIM[Stage 5: Simulation tests<br/>headless / GPU runners]
    SIM --> HIL[Stage 6: HIL / bench tests<br/>physical runner pool]
    HIL --> FIELD[Stage 7: Field / fleet trials<br/>manual or scheduled]
    BUILD --> ART[Artifact Store<br/>binaries, images, packages]
    SIM --> EVID[Evidence Store<br/>logs, bags, videos, reports]
    HIL --> EVID
    ORCH --> DASH[Dashboards + Notifications]
    EVID --> DASH
    ORCH --> TRK[Issue Tracker<br/>auto-filing with dedup]
```

#### Layer Responsibilities

| Layer | Responsibility | Typical Technologies |
| --- | --- | --- |
| Source control | Versioned code, configs, small test assets | Git, monorepo or multi-repo with `vcstool`/`west`/`repo` |
| Large data management | Datasets, bags, models, maps | Git LFS, DVC, lakeFS, object storage |
| Orchestrator | Pipeline definition, scheduling, gating | GitHub Actions, GitLab CI, Jenkins, Buildkite, Bazel remote execution, Tekton |
| Build environment | Reproducible toolchains and dependencies | Docker/OCI images, Nix, Bazel, colcon, CMake, Conan, vcpkg |
| Compute pool | Executors for jobs | Cloud VMs, on-prem servers, GPU nodes, ARM runners, Kubernetes |
| Simulation layer | Physics and sensor simulation | Gazebo, Isaac Sim, Webots, CARLA, MuJoCo, Unity/Unreal-based simulators |
| Hardware layer | Physical rigs and robots | HIL benches, device farms, robot testbeds |
| Artifact/evidence store | Immutable storage of outputs | S3-compatible storage, Artifactory, Nexus, OCI registry |
| Observability | Dashboards, trends, alerts | Grafana, Prometheus, ELK/Loki, vendor dashboards |
| Integration | Issue trackers, chat, requirements, release | Webhooks, REST APIs |

---

### Pipeline Stages in Detail

#### Stage 1: Static Analysis and Pre-Build Checks

Fast checks that need no compilation of the full system and provide feedback in seconds to minutes.

- Formatting and linting: `clang-format`, `clang-tidy`, `cppcheck`, `ruff`, `flake8`, `black`, `ament_lint` (ROS 2).
- Type checking: `mypy`, `pyright`.
- Dependency and license scanning, secret detection.
- Safety-coding-standard checkers (for example, MISRA C/C++ or AUTOSAR C++14 checkers) where required by the applicable standard.
- Build-file and manifest validation (for example, `package.xml`, launch file linting, URDF/SDF validation with `check_urdf` or `gz sdf --check`).
- Configuration schema validation (YAML parameter files against schemas).

**Example**

```yaml
static_analysis:
  stage: static
  image: registry.example.org/robot-ci-base@sha256:1a2b...
  script:
    - ament_cppcheck src/
    - ament_cpplint src/
    - ament_flake8 src/
    - check_urdf robot_description/urdf/robot.urdf
    - python tools/validate_params.py config/ --schema schemas/params.schema.json
  rules:
    - if: $CI_PIPELINE_SOURCE == "merge_request_event"
```

#### Stage 2: Build

Robotics builds are often slow and target multiple architectures.

- **Containerized builds** pin the OS userland and dependency versions so every runner produces equivalent output.
- **Build caching** (ccache, sccache, Bazel remote cache, Docker layer caching) reduces cycle time dramatically for incremental changes.
- **Cross-compilation** or **emulated/native ARM builds** target embedded platforms. Options include cross toolchains, QEMU user-mode emulation (functional but slow), and native ARM runners (faster and more faithful).
- **Multi-configuration matrix**: compiler (GCC/Clang), build type (Debug/Release/RelWithDebInfo), sanitizers (ASan, UBSan, TSan, MSan), and target distro or ROS distribution.
- **Workspace management** with `colcon` (ROS 2), `catkin` (ROS 1), or `west`/`repo`/`vcstool` for multi-repository dependency resolution.

**Example**

A matrix build definition:

```yaml
build:
  strategy:
    matrix:
      arch: [amd64, arm64]
      compiler: [gcc-12, clang-16]
      build_type: [Release, Debug]
  steps:
    - run: |
        colcon build \
          --cmake-args -DCMAKE_BUILD_TYPE=${{ matrix.build_type }} \
                       -DCMAKE_C_COMPILER=${{ matrix.compiler }} \
          --event-handlers console_cohesion+
    - run: colcon test --return-code-on-test-failure
```

The exact keys depend on the CI product; the structure is illustrative.

**Key Points**

- Building in Debug with sanitizers catches memory and concurrency defects that Release builds hide; run these configurations on a schedule if per-commit cost is too high.
- Record the toolchain versions and image digest in the build metadata so results trace to their environment.
- ARM emulation under QEMU can be an order of magnitude or more slower than native execution, so timing-sensitive tests must not run there. [Inference] The slowdown varies widely with workload.

#### Stage 3: Unit and Component Tests

Fast, deterministic tests of individual functions, classes, and nodes with dependencies replaced by test doubles.

- Frameworks: GoogleTest/GoogleMock, Catch2, doctest (C++); pytest, unittest (Python); `rostest`/`launch_testing` (ROS).
- Property-based testing (Hypothesis, RapidCheck) for algorithms such as kinematics and filters.
- Numerical tests with explicit tolerances rather than exact floating-point equality.
- Mocking of hardware drivers and time sources.
- Code coverage measurement (`gcov`/`lcov`, `llvm-cov`, `coverage.py`) with thresholds, and, where the standard requires, structural coverage such as MC/DC for high-integrity software.

**Example**

A numerically robust component test:

```cpp
#include <gtest/gtest.h>
#include "kinematics/two_link.hpp"

TEST(TwoLinkKinematics, ForwardInverseRoundTrip) {
  const double l1 = 0.5, l2 = 0.3;
  for (double q1 = -1.5; q1 <= 1.5; q1 += 0.25) {
    for (double q2 = 0.1; q2 <= 2.5; q2 += 0.25) {
      auto pose = forward(l1, l2, q1, q2);
      auto sol  = inverse(l1, l2, pose.x, pose.y);
      auto back = forward(l1, l2, sol.q1, sol.q2);
      EXPECT_NEAR(pose.x, back.x, 1e-9);
      EXPECT_NEAR(pose.y, back.y, 1e-9);
    }
  }
}
```

#### Stage 4: Integration Tests (Middleware in the Loop)

Multiple nodes or modules communicating through the real middleware (for example, ROS 2 with a DDS implementation) but without a physics simulator.

- Launch subsets of the system and assert on message flow, topic rates, latency, lifecycle transitions, and parameter handling.
- Use `launch_testing` in ROS 2 to start processes and assert on outputs and exit codes.
- Test QoS compatibility, message serialization, and transform (TF) tree consistency.
- Isolate tests using separate domain IDs or network namespaces to prevent cross-talk between parallel jobs.

**Key Points**

- Parallel integration tests on one runner can interfere through shared DDS discovery. Assign unique `ROS_DOMAIN_ID` values, use `ROS_LOCALHOST_ONLY`, or run each job in its own container network namespace.
- Timing assertions in shared CI environments are fragile. Prefer bounded-latency checks with generous margins or use simulated time to remove dependence on wall-clock scheduling.

#### Stage 5: Simulation Testing

Closed-loop execution of the full autonomy stack against a simulated world, sensors, and vehicle dynamics.

```mermaid
flowchart LR
    SCN[Scenario Definition<br/>world, actors, seed, goals] --> SIMENG[Simulator<br/>physics + sensors]
    SIMENG <-->|sensor data / actuator commands| SUT[Software Under Test<br/>perception, planning, control]
    SIMENG --> REC[Recorder<br/>bag / MCAP + metrics]
    REC --> ORACLE[Oracle / Metric Evaluator<br/>pass-fail criteria]
    ORACLE --> RESULT[Verdict + Evidence]
    SCN --> ORACLE
```

Elements of a scalable simulation CI capability:

- **Headless execution**: run simulators without a display (for example, Gazebo in server mode, or virtual framebuffers such as Xvfb where a renderer needs a display). GPU rendering for camera and lidar sensors may require GPU-equipped runners with proper driver and container passthrough (for example, the NVIDIA Container Toolkit).
- **Scenario-based testing**: parameterized scenarios (obstacle positions, lighting, sensor noise, actor behaviors) defined in data files rather than code, enabling systematic and randomized coverage.
- **Determinism controls**: fixed random seeds, fixed physics step sizes, simulated clock (`use_sim_time`), and controlled thread counts to reduce variance.
- **Parallelization**: run many scenarios concurrently across a fleet of runners; scenario sharding on a queue.
- **Automated oracles**: quantitative pass/fail metrics such as goal-reached rate, collision count, minimum clearance, path efficiency, time to goal, and control effort.
- **Record and replay**: capture full sensor and state logs so failures can be replayed offline.
- **Regression against baselines**: compare metrics with a stored baseline and flag statistically significant degradation.

**Example**

A scenario file and a corresponding pass criterion:

```yaml
scenario:
  id: NAV-SCN-0031
  version: 1.2.0
  world: worlds/warehouse_v4.sdf
  robot: robots/amr_r3b.urdf
  physics:
    step_size: 0.001
    real_time_factor: 0     # run as fast as possible
  random_seed: 424242
  repetitions: 30
  goals:
    - {x: 12.0, y: 4.0, timeout_s: 120}
  perturbations:
    lidar_noise_std: 0.02
    localization_initial_error_m: 0.15
oracle:
  metrics:
    goal_reached_rate: {min: 0.95}
    collisions: {max: 0}
    time_to_goal_p95_s: {max: 90}
```

Statistical evaluation across repetitions is often preferable to single-run verdicts. For a required success proportion, with $k$ successes in $n$ runs, an exact (Clopper-Pearson) or Wilson score confidence interval on the success rate can be compared with the threshold. The Wilson interval for observed proportion $\hat{p}$ at critical value $z$ is:

$$\frac{\hat{p} + \dfrac{z^2}{2n} \pm z\sqrt{\dfrac{\hat{p}(1-\hat{p})}{n} + \dfrac{z^2}{4n^2}}}{1 + \dfrac{z^2}{n}}$$

This supports decisions such as "the lower bound of the 95% interval on goal-reached rate exceeds 0.90." Independence of runs is assumed, which seeds and randomized initial conditions help but do not guarantee.

**Key Points**

- Simulation is a model of reality; a pass demonstrates behavior *in the model*. The gap between simulation and reality (the **sim-to-real gap**) must be understood and, where relevant, characterized against real data.
- Fixed seeds give repeatability but cover a single sample of the input space. Combine fixed-seed regression tests with seed-varied exploratory runs.
- GPU-dependent rendering can be nondeterministic across driver versions and hardware, which affects vision-based tests. [Inference] Exact reproducibility of rendered images across different GPUs is generally not guaranteed.

#### Stage 6: Hardware-in-the-Loop and Bench Testing

Execution of real software on real (or representative) hardware, with some elements simulated.

| Configuration | Real Elements | Simulated Elements | Purpose |
| --- | --- | --- | --- |
| Processor-in-the-loop (PIL) | Target processor | Plant, environment | Validate code on target CPU and timing |
| Hardware-in-the-loop (HIL) | Controller hardware, actuators drivers | Plant dynamics, sensors | Validate controller with realistic I/O |
| Sensor-in-the-loop | Real sensor, stimulated | Environment | Validate perception on real sensor output |
| Robot-in-the-loop / test cell | Full robot | Environment partially real | Validate integrated behavior |
| Device farm | Multiple identical devices | Test stimuli | Parallelize hardware tests |

Infrastructure requirements for a HIL runner pool:

- **Runner agents on physical hosts** connected to rigs, registered with the orchestrator using tags/labels (for example, `hil-rig-02`, `jetson-orin`) so jobs target the right hardware.
- **Resource locking and scheduling**: a rig is a mutually exclusive resource. Use locks, queues, or reservation systems so concurrent jobs do not collide (for example, Jenkins lockable resources, GitLab resource groups, or a dedicated scheduler such as LAVA or Labgrid).
- **Remote power and boot control**: programmable power switches, relays, USB hubs, and serial consoles to reset devices to a known state between runs.
- **Flashing and provisioning automation**: deploy the build under test to the device reproducibly (for example, `fastboot`, JTAG/SWD flashing, network boot, OTA mechanisms).
- **State reset**: return the rig and robot to a known initial condition (homing, battery state, mechanical reset).
- **Safety interlocks**: physical emergency stops, software watchdogs, geofencing, and torque/speed limits that remain active during automated tests. Unattended operation requires a risk assessment appropriate to the hardware.
- **Instrumentation**: data acquisition for signals, timestamps, and power draw, synchronized with software logs.
- **Health monitoring and calibration tracking**: detect and quarantine faulty rigs; record calibration certificates as configuration items.

**Example**

Tagging jobs to hardware and serializing access:

```yaml
hil_navigation:
  stage: hil
  tags: [hil-rig, jetson-orin]
  resource_group: hil-rig-02
  before_script:
    - ./rig/power_cycle.sh hil-rig-02
    - ./rig/flash.sh --device hil-rig-02 --image "$BUILD_ARTIFACT"
    - ./rig/wait_for_boot.sh hil-rig-02 --timeout 120
  script:
    - ./run_hil_suite.py --rig hil-rig-02 --suite navigation_smoke
  after_script:
    - ./rig/collect_logs.sh hil-rig-02 evidence/
    - ./rig/safe_state.sh hil-rig-02
  artifacts:
    when: always
    paths: [evidence/]
  timeout: 45m
```

**Key Points**

- Always run a **safe-state** action in cleanup (`after_script` or equivalent) regardless of test outcome so a failed job cannot leave hardware energized or in motion.
- Physical rigs fail for reasons unrelated to the code under test (loose cables, thermal throttling, worn components). Distinguish **infrastructure failures** from **test failures** in reporting to avoid spurious defects.
- Cap job duration with hard timeouts and watchdogs to prevent a hung rig from blocking the pool.

#### Stage 7: Field and Fleet Trials

The top of the pyramid involves real-world operation.

- Typically manual or scheduled rather than per-commit.
- Structured test records linked to the campaign manifest (location, weather, terrain, payload, operator).
- Telemetry and log upload pipelines that feed data back into CI as regression datasets (field failures become replayable test cases).
- Staged rollouts for deployed fleets: canary groups, phased deployment, and rollback capability. These are release-engineering practices that extend CI into continuous delivery.

---

### Environment Reproducibility

CI verdicts are only meaningful if the environment is controlled.

| Technique | Purpose | Notes |
| --- | --- | --- |
| Container images pinned by digest | Fix OS userland and dependencies | Tags are mutable; digests are not |
| Multi-stage Dockerfiles | Separate build tools from runtime image | Smaller deployment images |
| Lockfiles and vendored dependencies | Fix transitive dependencies | `rosdep` alone does not pin versions |
| Nix or Bazel hermetic builds | Aim for bit-reproducible builds | Higher initial effort, ecosystem-dependent |
| Infrastructure as Code (Ansible, Terraform) | Reproduce runners and rigs | Version the rig definitions |
| Base image hierarchy | Layer: OS, then middleware, then tools, then project | Rebuild on a schedule and on dependency change |
| Recorded configuration manifest | Trace each run to its inputs | See the campaign manifest concept below |

A **campaign manifest** is a machine-readable record pinning the SUT commit, test baseline, datasets, environment image digest, tool versions, and hardware identifiers for a run. It is the artifact that makes a CI result reproducible and auditable.

**Example**

A layered Dockerfile for a ROS 2 CI base image:

```dockerfile
# Layer 1: pinned OS + middleware base (digest recorded at baseline time)
FROM osrf/ros@sha256:<digest-recorded-at-baseline-time> AS base

# Layer 2: build and analysis tools with explicit versions
RUN apt-get update && apt-get install -y --no-install-recommends \
      ccache=4.* \
      clang-tidy-16 \
      lcov \
      python3-colcon-common-extensions \
      python3-pytest \
    && rm -rf /var/lib/apt/lists/*

ENV CCACHE_DIR=/ccache CCACHE_MAXSIZE=5G
ENV CC="ccache gcc" CXX="ccache g++"

# Layer 3: project dependencies resolved from a locked list
COPY rosdep-lock.txt /tmp/
RUN xargs -a /tmp/rosdep-lock.txt apt-get install -y --no-install-recommends

WORKDIR /ws
```

Version wildcards such as `4.*` only partially pin the toolchain. Package repository contents change over time, so rebuilding an image later may not reproduce the original. Storing the built image and referencing it by digest is more reliable than rebuilding from a Dockerfile.

**Key Points**

- Pin by content digest, and keep the built image in a registry, so that reproduction does not depend on upstream repositories remaining unchanged.
- Rebuild base images on a controlled cadence to absorb security updates, and treat the rebuild as a versioned change that triggers regression runs.
- Track tool versions used for safety-relevant verification; in regulated domains, tool upgrades may require re-evaluation of tool confidence or qualification.

---

### Managing Large Artifacts and Data

| Data Type | Challenge | Approach |
| --- | --- | --- |
| Sensor logs (rosbag2, MCAP) | Gigabytes per run | Object storage with lifecycle policies; index metadata; retain failing runs longer than passing runs |
| Datasets and maps | Versioning and integrity | DVC, Git LFS, or content-addressed store with hash pinning |
| Neural network models | Large binaries with training provenance | Model registry (for example, MLflow) plus dataset and training-config versions |
| Simulation worlds and assets | Mixed text and binary | Version in VCS/LFS; hash in scenario file |
| Build artifacts | Large, reproducible | Artifact repository with retention rules; avoid storing what can be rebuilt deterministically |
| Video and screenshots | Human review of failures | Capture on failure; compress; link from the report |

Practices:

- **Cache aggressively** (dependencies, build outputs, datasets on runner disks) but validate cache keys against lockfiles and hashes to avoid stale-cache verdicts.
- **Tiered retention**: keep summary metrics indefinitely, full logs for a defined window, and evidence for released baselines for the required retention period. [Unverified] Regulatory retention durations depend on the applicable standard, jurisdiction, and contract.
- **Store evidence immutably** with hashes and sign manifests where audit is required.
- **Egress and cost awareness**: cloud storage and transfer costs grow quickly with sensor data volumes.

---

### Scheduling, Triggering, and Test Selection

Running everything on every commit is neither affordable nor necessary. Routing strategy determines cost and feedback speed.

| Trigger | Typical Scope |
| --- | --- |
| Every commit / pull request | Static analysis, build, unit and component tests, fast integration tests, small simulation smoke suite |
| Merge to main | Broader integration and simulation regression |
| Nightly | Full simulation suite, sanitizer builds, long-duration soak tests, extended scenario sweeps |
| Weekly / pre-release | Full HIL suite, endurance tests, performance benchmarks, cross-platform matrix |
| Release candidate | Complete campaign, all baselines pinned, evidence packaged |
| On dependency or environment change | Rebuild images and rerun affected suites |
| Manual / scheduled | Field trials and fleet validation |

#### Test Selection and Prioritization

- **Change-based selection**: map changed files to affected packages and tests using the dependency graph (Bazel query, `colcon` package graph, or custom maps) and run only impacted tests.
- **Risk-based prioritization**: run tests covering safety-relevant or historically failure-prone areas first.
- **Fail-fast ordering**: run cheap, high-signal tests before expensive ones so failures surface early and free resources.
- **Sharding**: split large suites across parallel runners.
- **Path filters**: skip simulation for documentation-only changes, with caution that filters do not skip tests for changes with indirect effects (for example, shared configuration).

Selective execution reduces cost but risks missing indirect dependencies. Periodic full runs (nightly) act as a safety net that catches what selection misses.

A simple cost model for a pipeline of $m$ stages, where stage $i$ has duration $t_i$, pass probability $p_i$ (independent, illustrative), and stages run sequentially with fail-fast, gives the expected pipeline duration:

$$E[T] = \sum_{i=1}^{m} t_i \prod_{j=1}^{i-1} p_j$$

Ordering stages by ascending $t_i / (1 - p_i)$ tends to reduce expected duration when each stage's failure detects a distinct class of problem, since cheap stages that fail often eliminate the need to run costly ones. [Inference] Real stages are correlated and not independent, so treat this as a heuristic for ordering, not an exact optimizer.

---

### Flakiness and Nondeterminism Management

Flaky tests (tests that pass and fail without code change) erode trust in CI and are especially common in robotics.

#### Sources of Flakiness in Robotics

| Source | Example |
| --- | --- |
| Timing and scheduling | Wall-clock assertions under CPU contention |
| Middleware | DDS discovery delays, QoS mismatches, message loss |
| Simulation | Physics nondeterminism, real-time factor variation, GPU rendering differences |
| Concurrency | Race conditions in multi-threaded nodes |
| Resource contention | Shared rigs, ports, or domain IDs |
| Environment drift | Unpinned dependencies changing under a fixed commit |
| Hardware | Sensor noise, connection glitches, thermal effects |
| Test design | Insufficient waits, order dependence, shared mutable state |

#### Mitigation Strategies

- **Use simulated time** and deterministic stepping to remove wall-clock dependence.
- **Replace sleeps with condition-based waits** with timeouts (wait until a message arrives or a state is reached).
- **Isolate** parallel jobs (unique domain IDs, containers, network namespaces, separate ports).
- **Fix seeds** and log them so failures can be replayed.
- **Detect flakiness statistically**: rerun failing tests and record pass/fail history; a test with intermittent history is flagged. If a test fails with probability $p$ per run, the chance a failure is masked by $r$ automatic retries (pass on any of $r+1$ attempts) is $1 - p^{r+1}$ for the pass verdict. Retries can conceal real intermittent defects, so retried passes should be recorded and reported, not silently accepted.
- **Quarantine** persistently flaky tests into a non-gating suite with an owner and expiry, tracked as a controlled record in the issue tracker.
- **Distinguish flaky product defects from flaky tests**: an intermittent failure caused by a real race condition in the product is a genuine defect, not test noise. Do not blanket-retry it away.

**Key Points**

- Automatic retries are a tool for *classifying* flakiness, not a substitute for fixing it. Track retry rates as a health metric.
- Publish a flakiness dashboard; a rising flaky-test count is a leading indicator of degrading feedback quality.
- Never let quarantine become permanent. Set expiry dates and review them.

---

### Performance, Real-Time, and Resource Testing in CI

- **Latency and throughput benchmarks** (message rates, planner cycle time, control-loop jitter) on dedicated, stable hardware rather than noisy shared runners. Benchmarks on shared cloud VMs have high variance because of noisy neighbors.
- **Statistical comparison** with a baseline (repeated measurements, nonparametric tests) rather than single-number thresholds.
- **Real-time verification** on a real-time kernel (PREEMPT_RT) or RTOS target: measure scheduling latency with tools such as `cyclictest` on the actual target.
- **Resource profiling**: CPU, memory, and power under load; memory leak detection through long-running soak tests and sanitizers/Valgrind.
- **Worst-case execution time (WCET)**: measurement-based estimates are lower bounds on true WCET; static analysis tools provide safe upper bounds for suitable code. [Inference] Which approach is acceptable depends on the required integrity level.

**Example**

A benchmark comparison gate using a tolerance band:

```python
import statistics as st

def regression_check(baseline_ms, candidate_ms, tolerance=0.10):
    """Flag regression if median latency degrades beyond tolerance."""
    b = st.median(baseline_ms)
    c = st.median(candidate_ms)
    delta = (c - b) / b
    return {"baseline_median_ms": b, "candidate_median_ms": c,
            "relative_change": delta, "regressed": delta > tolerance}

print(regression_check([4.9, 5.0, 5.1, 5.0, 4.8],
                       [5.6, 5.5, 5.7, 5.4, 5.6]))
```

**Output**

```text
{'baseline_median_ms': 5.0, 'candidate_median_ms': 5.6, 'relative_change': 0.12, 'regressed': True}
```

A fixed 10% tolerance on a handful of samples is a crude gate. Robust practice uses more samples, dispersion measures, and statistical tests appropriate to the measurement noise.

---

### Security and Safety of the CI Infrastructure

CI systems execute code and often control physical hardware, so they are high-value targets and potential safety hazards.

| Concern | Practice |
| --- | --- |
| Untrusted code from forks or external contributors | Do not run untrusted pull-request code on runners with secrets or physical hardware access; use ephemeral, isolated runners and require maintainer approval |
| Secrets management | Use the orchestrator's secret store or a vault; scope credentials narrowly; avoid printing secrets to logs |
| Supply-chain integrity | Pin third-party actions/plugins by commit SHA; verify dependency hashes; generate SBOMs; consider SLSA-style provenance and signed artifacts (for example, Sigstore/cosign) |
| Runner isolation | Ephemeral containers or VMs; no persistent state across jobs; least-privilege service accounts |
| Physical safety | Hardware runners should not execute arbitrary code unattended; require review before code reaches motion-capable hardware; keep independent hardware e-stops and limits |
| Network segmentation | Isolate HIL and robot networks from general corporate networks; restrict outbound access |
| Audit logging | Retain pipeline logs and changes to pipeline configuration |
| Access control | Restrict who can modify pipeline definitions, trigger hardware jobs, or alter rig configuration |

**Key Points**

- **Pipeline definitions are safety-relevant configuration items.** A change that disables a test stage or loosens a threshold alters verification outcomes and belongs under change control with review.
- Self-hosted runners attached to real robots must never run unreviewed code from arbitrary contributors. This is both a security and a physical-safety requirement.
- Software supply-chain attacks on CI dependencies are an established threat category; pinning and verification reduce exposure but do not eliminate it.

---

### Observability and Reporting

A CI system should make the health of the pipeline and of the product visible.

- **Per-run reports**: pass/fail summaries, coverage, simulation metrics, performance deltas, and links to logs, videos, and bags.
- **Trend dashboards**: build duration, queue time, pass rate, flakiness rate, coverage trend, simulation success rate, HIL rig utilization and failure rate.
- **Failure triage aids**: automatic classification of infrastructure failure vs test failure vs product defect (for example, by matching known infrastructure error signatures), failure clustering by signature, and bisection support.
- **Notifications**: routed by ownership (code owners), with noise controls to avoid alert fatigue.
- **Automatic defect filing**: create issues from failures with deduplication keyed on test ID and failure signature, and require human triage before assignment.
- **Bisection**: automated search for the first bad commit using `git bisect` driven by a reproducible failing test, feasible when the failing test is deterministic and fast enough.

| Metric | Why It Matters |
| --- | --- |
| Median and p95 pipeline duration | Developer feedback speed |
| Queue wait time | Capacity adequacy, especially for scarce rigs |
| Pass rate (first attempt) | Signal quality |
| Flaky-test rate and retry rate | Trustworthiness of results |
| Mean time to detect / repair a broken main | CI responsiveness |
| Rig availability and utilization | Hardware pool sizing |
| Coverage and simulation scenario counts | Verification breadth |
| Cost per pipeline run | Economic sustainability |

**Key Points**

- Keep **main branch green** as a team norm; a broken main blocks everyone, so enforce merge gating (required checks) and fast rollback of breaking changes.
- Separate infrastructure health metrics from product quality metrics so that pipeline problems are not misread as code regressions.
- Long queues on shared rigs are a signal to add capacity, improve scheduling, or shift tests down to simulation.

---

### Scaling and Cost Management

| Lever | Description |
| --- | --- |
| Elastic cloud runners | Autoscale CPU and GPU runners for peak demand; use spot/preemptible instances for fault-tolerant simulation batches |
| Kubernetes-based execution | Schedule simulation pods across a cluster with resource quotas and GPU scheduling |
| Remote build and cache | Share compilation results across runners and developers |
| Test sharding and parallelism | Reduce wall-clock time by distributing work |
| Test selection | Avoid running unaffected tests |
| Tiered pipelines | Reserve expensive stages for merges, nightlies, and releases |
| Simulation fidelity tiers | Use low-fidelity fast simulation for broad sweeps and high-fidelity for targeted validation |
| Right-sizing | Match runner resources to job needs; avoid GPU runners for CPU-only jobs |
| Retention policies | Expire bulky artifacts on a schedule |

Spot or preemptible instances can be reclaimed mid-job, so jobs must be idempotent or checkpointed, and results must not depend on a single uninterrupted run.

**Key Points**

- Hardware pools scale linearly with purchase and space, not elastically. Prioritize shifting verification into simulation where the sim-to-real gap allows, and reserve hardware for what only hardware can validate.
- Measure cost per verification objective, not only cost per run, to guide investment.

---

### Configuration Management Integration

CI infrastructure is the mechanism that produces controlled, traceable evidence, so it must integrate with configuration management.

- **Generate a campaign manifest automatically** for each run pinning SUT commit, test baseline, datasets, environment image digest, tool versions, and hardware IDs.
- **Store manifests and results together** in immutable storage, with hashes and optional signatures.
- **Version the pipeline definition** in the repository and review changes to it.
- **Tag baselines** from green pipelines and link them to requirements and traceability data.
- **Detect stale results** by comparing manifest inputs with the current baseline.

**Example**

Step that emits a manifest during a CI run:

```yaml
- name: Emit campaign manifest
  run: |
    python tools/make_manifest.py \
      --sut-commit "$GITHUB_SHA" \
      --image-digest "$(cat .ci/image.digest)" \
      --toolchain-file .ci/toolchain.lock \
      --rig "${RIG_ID:-none}" \
      --out evidence/manifest.json
    sha256sum evidence/* > evidence/SHA256SUMS
```

---

### Regulated and Safety-Critical Considerations

In domains governed by standards such as ISO 26262 (automotive), IEC 61508 (functional safety), DO-178C (avionics), IEC 62304 (medical device software), and EN 50128 (rail), CI infrastructure contributes to the verification evidence chain.

- **Tool confidence and qualification**: compilers, static analyzers, coverage tools, and possibly CI components may need classification and evidence appropriate to their impact. The required rigor depends on the standard and the tool's potential to introduce or fail to detect errors.
- **Independence of verification**: the standard may require that verification be independent of development, influencing repository permissions, pipeline ownership, and who may modify tests.
- **Structural coverage requirements**: higher integrity levels may require statement, branch, or MC/DC coverage measured with suitable tools.
- **Traceability**: requirement-to-test-to-result links maintained automatically.
- **Evidence retention and integrity**: immutable, signed, and retrievable for the required period.
- **Change impact analysis**: modifications to CI configuration or toolchain trigger impact assessment and possibly re-verification.

The specific obligations depend on the applicable standard, edition, and integrity level. Consult the current text of the relevant standard and your quality/safety organization.

---

### Example: End-to-End Pipeline Definition

A condensed multi-stage pipeline illustrating the concepts above (syntax is generic and would be adapted to the chosen orchestrator):

```yaml
stages: [static, build, unit, integration, simulation, hil, report]

variables:
  CI_IMAGE: registry.example.org/robot-ci@sha256:1a2b...

static:
  stage: static
  image: $CI_IMAGE
  script: [./ci/lint.sh, ./ci/validate_models.sh]

build:
  stage: build
  image: $CI_IMAGE
  parallel:
    matrix:
      - ARCH: [amd64, arm64]
        BUILD_TYPE: [Release, Debug]
  script:
    - colcon build --cmake-args -DCMAKE_BUILD_TYPE=$BUILD_TYPE
  cache:
    key: ccache-$ARCH-$BUILD_TYPE-$CI_COMMIT_REF_SLUG
    paths: [/ccache]
  artifacts:
    paths: [install/]

unit:
  stage: unit
  image: $CI_IMAGE
  script:
    - colcon test --return-code-on-test-failure
    - lcov --capture --directory build --output-file coverage.info
  coverage: '/lines\.*: (\d+\.\d+)%/'

integration:
  stage: integration
  image: $CI_IMAGE
  variables: {ROS_DOMAIN_ID: "$CI_JOB_ID_MOD"}
  script: [./ci/run_integration.sh]

simulation:
  stage: simulation
  tags: [gpu]
  parallel: 8                      # shard scenarios across 8 runners
  script:
    - ./ci/run_scenarios.py --shard $CI_NODE_INDEX/$CI_NODE_TOTAL
  artifacts:
    when: always
    paths: [evidence/sim/]
  rules:
    - if: $CI_COMMIT_BRANCH == "main"
    - if: $CI_PIPELINE_SOURCE == "schedule"

hil:
  stage: hil
  tags: [hil-rig]
  resource_group: hil-rig-02
  script: [./ci/hil_suite.sh]
  after_script: [./rig/safe_state.sh hil-rig-02]
  rules:
    - if: $CI_PIPELINE_SOURCE == "schedule"
    - if: $CI_COMMIT_TAG =~ /^rc-/

report:
  stage: report
  script:
    - python tools/make_manifest.py --out evidence/manifest.json
    - python tools/publish_report.py evidence/
  when: always
```

The `CI_JOB_ID_MOD` variable is a placeholder for a value derived to produce distinct DDS domain IDs; real pipelines compute this within the job script.

---

### Common Pitfalls

- **Treating simulation success as proof of real-world correctness**: simulation results validate the model-plus-software, not reality.
- **Unpinned environments**: floating base images or unlocked dependencies cause silent verdict changes without any code change.
- **Running untrusted code on hardware runners**: a security and physical-safety hazard.
- **No safe-state cleanup**: failed jobs leaving robots powered or in motion.
- **Confusing infrastructure failures with test failures**: rig faults generate spurious defect reports and erode trust.
- **Wall-clock timing assertions on shared runners**: guaranteed flakiness.
- **Blanket retries hiding real intermittent defects**: race conditions dismissed as noise.
- **Stale caches producing false passes**: cache keys not tied to lockfile and source hashes.
- **Unbounded artifact growth**: cost and storage explosion from sensor data without retention policy.
- **Single-fidelity testing**: relying only on simulation or only on hardware instead of a layered pyramid.
- **Ignoring pipeline configuration as a controlled item**: unreviewed edits that weaken verification.
- **Monolithic slow pipelines**: developers bypass CI when feedback takes hours; use tiered, selective execution.
- **Ignoring GPU/driver drift**: vision-dependent tests sensitive to driver and library versions.
- **Overfitting to fixed seeds**: passing the same seed forever while untested seeds fail.
- **No ownership for shared rigs**: unmaintained hardware pools degrade silently.

---

### Implementation Roadmap

1. **Containerize the build environment** and pin by digest; version the Dockerfiles.
2. **Automate build and unit tests** on every commit with caching and a green-main policy.
3. **Add static analysis, linting, and model/config validation** as fast pre-build gates.
4. **Introduce integration tests** with isolated middleware (unique domain IDs, containers).
5. **Stand up headless simulation** with scenario files, fixed seeds, automated oracles, and sharded parallel execution.
6. **Add sanitizer, coverage, and performance-regression jobs** on merge and nightly schedules.
7. **Build the hardware runner pool** with tagging, resource locking, remote power, automated flashing, safe-state cleanup, and safety interlocks.
8. **Manage large artifacts** with LFS/DVC, object storage, and tiered retention.
9. **Emit campaign manifests and store immutable evidence** with hashes for every significant run.
10. **Harden security**: isolate runners, restrict untrusted code, pin supply-chain dependencies, segment networks.
11. **Instrument observability**: dashboards for duration, flakiness, queue time, rig health, and cost; automatic defect filing with deduplication.
12. **Optimize scale and cost**: test selection, elastic runners, fidelity tiers, and retention policies.
13. **Formalize for regulated contexts**: tool confidence evidence, independence controls, traceability, and change control of pipeline configuration.
14. **Run reproducibility drills**: periodically rebuild an old campaign from its manifest and compare verdicts.

---

**Conclusion**

Continuous integration infrastructure for robotics extends familiar CI principles into a cyber-physical setting where simulation, heterogeneous hardware, nondeterminism, and safety all shape the design. Effective systems layer verification by fidelity, routing each change to the cheapest sufficient level, and invest in reproducible environments, scalable simulation, carefully managed hardware pools with safe-state discipline, disciplined artifact handling, and flakiness control. The infrastructure is itself a safety- and security-relevant configuration item: its pipeline definitions, runners, and toolchains must be version-controlled, reviewed, and protected, and it should emit manifests and immutable evidence so that every verdict is reproducible and auditable. Simulation results demonstrate behavior within a model, and hardware and field verification remain necessary to close the gap to reality.

**Related Topics**

- Simulation-based testing and scenario generation for robotics
- Hardware-in-the-loop rig design and resource scheduling (LAVA, Labgrid)
- ROS 2 testing frameworks (`launch_testing`, `ament` linters, `colcon test`)
- Hermetic and reproducible builds (Bazel, Nix)
- Flaky test detection, quarantine, and statistical classification
- Sim-to-real gap characterization and simulator validation
- Record-and-replay testing with rosbag2 and MCAP
- Software supply-chain security for CI (SLSA, Sigstore, SBOM)
- Test selection, prioritization, and impact-based regression
- Real-time performance verification (PREEMPT_RT, `cyclictest`, WCET analysis)
- Continuous delivery, staged rollout, and OTA update verification for fleets
- Tool confidence and qualification for safety standards
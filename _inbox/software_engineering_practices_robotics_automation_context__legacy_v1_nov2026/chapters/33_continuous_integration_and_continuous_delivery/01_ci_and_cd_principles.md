## CI and CD Principles


### Overview

**Continuous Integration (CI)** is the practice of merging every developer's work into a shared mainline frequently (at least daily), with each merge automatically built and verified by a repeatable, automated process. **Continuous Delivery (CD)** extends CI so that every change that passes the pipeline is always in a releasable state and can be deployed on demand through an automated, repeatable path. **Continuous Deployment** goes one step further: every change that passes all automated gates is released to production without a manual approval step.

In robotics and automation, these practices face constraints that web-service teams rarely meet:

- **Physical consequences.** Defective software can damage equipment or injure people, so pipeline gates must include safety evidence, not only functional tests.
- **Hardware dependence.** Behavior depends on sensors, actuators, firmware, and real-time timing, so some tests need Hardware-in-the-Loop (HIL) benches or physical robots.
- **Heterogeneous targets.** Code is cross-compiled for embedded controllers, edge computers, and cloud services, often across several CPU architectures.
- **Fleet deployment.** "Production" is a fleet of robots in customer sites, with limited connectivity, battery constraints, and tasks in progress.
- **Non-determinism.** Simulation and perception pipelines can be flaky if time, randomness, and physics are not controlled.

**Key Points**

- CI is about *integration frequency and fast feedback*; CD is about *keeping the mainline releasable and making release a low-risk routine*.
- The pipeline is the single, automated path from commit to release. Bypass paths undermine every guarantee it provides.
- Build artifacts once, then promote the same immutable artifact through environments.
- Deployment (placing software on robots) and release (activating behavior for users) can be decoupled with feature flags and staged rollouts.
- In safety-critical contexts, "continuous" usually means continuous *readiness* with controlled, evidence-backed release gates rather than unrestricted automatic deployment.

### Core Terminology

| Term | Meaning |
| --- | --- |
| Mainline (trunk) | The primary integration branch from which releases are cut |
| Commit stage | The first, fastest pipeline stage: compile, lint, and run fast unit tests |
| Deployment pipeline | The automated sequence of stages that takes a change from commit to production, accumulating confidence at each stage |
| Quality gate | An automated pass/fail criterion that a change must satisfy to advance |
| Artifact | An immutable build output such as a container image, firmware binary, Debian package, or model file |
| Release candidate | An artifact that has passed the pipeline stages required for potential release |
| Promotion | Advancing the same artifact to the next environment rather than rebuilding it |
| Environment | A target for deployment, such as simulation, staging bench, pilot fleet, or production fleet |
| Pipeline as code | Pipeline definitions stored in version control alongside the source |
| Hermetic build | A build whose result depends only on declared inputs, not on ambient machine state or network |
| Reproducible build | A build that produces bit-identical (or functionally identical) outputs from the same inputs |
| HIL (Hardware-in-the-Loop) | Testing in which real hardware (controller, sensors, or actuators) is connected to a simulated environment |
| SIL (Software-in-the-Loop) | Testing the production software against a simulated plant and environment, with no real hardware |
| OTA (Over-the-Air) update | Remote delivery and installation of software to deployed devices |
| Feature flag | A runtime switch that enables or disables behavior without redeploying |
| Canary / ring rollout | Releasing to a small subset first and widening only if health metrics hold |
| Rollback | Returning to a previously known-good version |
| Flaky test | A test that sometimes passes and sometimes fails on the same code |
| DORA metrics | Delivery performance measures: deployment frequency, lead time for changes, change failure rate, and recovery time |
| SBOM | Software Bill of Materials, a machine-readable inventory of components in an artifact |

### Foundations

CI emerged from Extreme Programming practices in the late 1990s and was popularized by Martin Fowler's description of the practice and by build servers such as CruiseControl, later Jenkins and hosted CI services. The Continuous Delivery book by Jez Humble and David Farley formalized the *deployment pipeline* and the principle that software should always be in a deployable state. Subsequent research by the DORA program connected these practices to delivery performance outcomes.

The canonical CI practices include:

1. Maintain a single source repository for everything needed to build.
2. Automate the build.
3. Make the build self-testing.
4. Commit to the mainline frequently.
5. Build every mainline commit on an integration machine.
6. Fix broken builds immediately.
7. Keep the build fast.
8. Test in a clone of the production environment.
9. Make it easy to get the latest deliverables.
10. Make build status visible to everyone.
11. Automate deployment.

### Guiding Principles

| Principle | Meaning | Robotics implication |
| --- | --- | --- |
| Everything in version control | Source, build scripts, pipeline definitions, infrastructure, configuration, and parameters | Include URDF models, launch files, calibration defaults, safety-zone definitions, and map assets |
| Automate repetitive work | Humans handle judgment; machines handle repetition | Automate flashing, bench setup, and fleet updates that engineers otherwise perform by hand |
| Integrate in small batches | Small changes are easier to review, test, and revert | Avoid long-lived branches for controller or perception rewrites; use flags to merge incomplete work safely |
| Keep the mainline releasable | A red mainline is the team's top priority | A broken mainline blocks everyone from testing on shared benches and robots |
| Fast feedback first | Cheap, fast checks run before slow, expensive ones | Static analysis and unit tests before simulation; simulation before HIL; HIL before field |
| Build once, deploy many | Never rebuild between environments | The binary tested on the HIL bench must be the binary flashed to the fleet |
| Same process everywhere | The deployment mechanism is identical across environments | Staging bench and production fleet use the same OTA tooling, exercising it constantly |
| Production-like testing | Test environments mirror production in the ways that matter | Match CPU architecture, OS image, middleware versions, and real-time kernel configuration |
| Determinism and reproducibility | Same inputs yield same outputs | Pin dependencies, seed random generators, control simulated time |
| Stop the line | When the pipeline breaks, fix before adding features | Prevents compounding failures and loss of trust in the pipeline |
| Shared ownership | Everyone owns quality and pipeline health | Firmware, perception, and operations engineers all maintain their gates |
| Decouple deploy from release | Delivering code is separate from activating behavior | Ship disabled behavior to the fleet, enable it per site after validation |
| Make rollback routine | Recovery is rehearsed, not improvised | Test A/B partition rollback and version pinning on benches regularly |
| Measure and improve | Use data to find bottlenecks | Track lead time, flakiness, and bench queue time |
| Security and compliance by design | Controls are embedded in the pipeline | Signing, SBOM generation, and traceability evidence are pipeline outputs |

### Scope of CI, Continuous Delivery, and Continuous Deployment

The boundaries between the three practices vary by organization. The diagram shows a common interpretation.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 280" width="860" height="280" role="img" aria-labelledby="scopeTitle">
<title id="scopeTitle">CI, Continuous Delivery, and Continuous Deployment Scope (svg_diagram)</title>
<text x="430" y="26" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#35507a">CI, Continuous Delivery, and Continuous Deployment Scope (svg_diagram)</text>
<rect x="20" y="50" width="120" height="60" rx="6" fill="#eef3fb" stroke="#35507a" />
<text x="80" y="85" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1b2a41">Commit</text>
<rect x="160" y="50" width="120" height="60" rx="6" fill="#eef3fb" stroke="#35507a" />
<text x="220" y="75" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1b2a41">Build +</text>
<text x="220" y="92" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1b2a41">Unit Test</text>
<rect x="300" y="50" width="120" height="60" rx="6" fill="#eef3fb" stroke="#35507a" />
<text x="360" y="75" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1b2a41">Sim + Integration</text>
<text x="360" y="92" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1b2a41">Test</text>
<rect x="440" y="50" width="120" height="60" rx="6" fill="#eef3fb" stroke="#35507a" />
<text x="500" y="75" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1b2a41">Package +</text>
<text x="500" y="92" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1b2a41">Sign Artifact</text>
<rect x="580" y="50" width="120" height="60" rx="6" fill="#eef3fb" stroke="#35507a" />
<text x="640" y="75" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1b2a41">Staging + HIL</text>
<text x="640" y="92" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1b2a41">Acceptance</text>
<rect x="720" y="50" width="120" height="60" rx="6" fill="#eef3fb" stroke="#35507a" />
<text x="780" y="75" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1b2a41">Production</text>
<text x="780" y="92" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1b2a41">Fleet Rollout</text>
<line x1="140" y1="80" x2="158" y2="80" stroke="#35507a" stroke-width="1.5" marker-end="url(#ah)" />
<line x1="280" y1="80" x2="298" y2="80" stroke="#35507a" stroke-width="1.5" marker-end="url(#ah)" />
<line x1="420" y1="80" x2="438" y2="80" stroke="#35507a" stroke-width="1.5" marker-end="url(#ah)" />
<line x1="560" y1="80" x2="578" y2="80" stroke="#35507a" stroke-width="1.5" marker-end="url(#ah)" />
<line x1="700" y1="80" x2="718" y2="80" stroke="#35507a" stroke-width="1.5" marker-end="url(#ah)" />
<line x1="20" y1="140" x2="420" y2="140" stroke="#35507a" stroke-width="2" />
<text x="220" y="158" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1b2a41">Continuous Integration: merge, build, and test every change</text>
<line x1="20" y1="180" x2="700" y2="180" stroke="#35507a" stroke-width="2" />
<text x="360" y="198" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1b2a41">Continuous Delivery: always releasable; production release is a deliberate manual decision</text>
<line x1="20" y1="220" x2="840" y2="220" stroke="#35507a" stroke-width="2" />
<text x="430" y="238" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1b2a41">Continuous Deployment: every change that passes all gates reaches production automatically</text>
<text x="430" y="266" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#555555">Stage boundaries vary by organization; this is one common interpretation.</text>
</svg>

| Aspect | Continuous Integration | Continuous Delivery | Continuous Deployment |
| --- | --- | --- | --- |
| Goal | Detect integration problems early | Always have a releasable build | Release every passing change automatically |
| Human gate before production | Not applicable | Yes (approval or scheduling) | No |
| Typical robotics fit | Universal | Common for fleets with customer-managed rollouts | Common for cloud services, simulators, internal tooling, and non-safety fleet analytics; rare for safety-rated robot software |

### The Deployment Pipeline

A deployment pipeline is a progressive series of verification stages. Early stages are fast and cheap; later stages are slower, costlier, and closer to reality. A failure at any stage stops the change and notifies its author.

```mermaid
flowchart LR
    A["Commit or Pull Request"] --> B["Stage 1: Static analysis and build"]
    B --> C["Stage 2: Unit and component tests"]
    C --> D["Stage 3: Simulation and integration tests"]
    D --> E["Stage 4: Package and sign artifact"]
    E --> F["Stage 5: HIL bench tests"]
    F --> G["Stage 6: Staging fleet"]
    G --> H{"Release approval"}
    H -->|approved| I["Stage 7: Staged production rollout"]
    H -->|rejected| J["Backlog or fix"]
    B -->|fail| X["Notify author and stop the line"]
    C -->|fail| X
    D -->|fail| X
    F -->|fail| X
    G -->|fail| X
```

#### Stage Responsibilities

| Stage | Purpose | Typical checks | Typical failure policy |
| --- | --- | --- | --- |
| Commit stage | Rapid sanity feedback | Formatting, linting, compilation, unit tests, static analysis (e.g., clang-tidy, cppcheck, MISRA checkers where required) | Block merge |
| Component/integration | Verify modules cooperate | Message interface compatibility, node-level tests, launch tests, contract tests with mocked hardware | Block merge |
| Simulation | Validate behavior in virtual worlds | Scenario suites (obstacle avoidance, docking, failure injection), regression metrics | Block merge or block release, depending on scenario criticality |
| Packaging | Create immutable deliverables | Container image, firmware image, SBOM, signature, release manifest | Block promotion |
| HIL | Validate timing and hardware interaction | Sensor/actuator interfaces, fieldbus timing, watchdog behavior, safety-function checks | Block release |
| Staging fleet | Verify deployment mechanics and soak behavior | OTA install, rollback, long-duration runs, telemetry health | Block release |
| Production rollout | Reduce blast radius | Ring-based rollout, automatic health checks, kill switch | Halt and roll back |

### Pipeline Design Mathematics

#### Fail-Fast Ordering

Suppose a pipeline runs independent checks in sequence and stops at the first failure. Let check $i$ have cost $c_i$ and probability $p_i$ of detecting a problem (and halting the pipeline). The expected cost of a run is:

$$E[C] = c_1 + (1-p_1)c_2 + (1-p_1)(1-p_2)c_3 + \dots$$

Under the simplifying assumption that detection probabilities are independent, expected cost is minimized by ordering checks by ascending $c_i/p_i$.

**Example**

Three checks: A (cost 2 minutes, $p=0.3$), B (cost 10 minutes, $p=0.5$), C (cost 60 minutes, $p=0.2$).

- Order A, B, C: $E[C] = 2 + 0.7 \times 10 + 0.7 \times 0.5 \times 60 = 30$ minutes.
- Order C, B, A: $E[C] = 60 + 0.8 \times 10 + 0.8 \times 0.5 \times 2 = 68.8$ minutes.

Real checks are rarely independent, so treat the ratio as a heuristic, but the lesson holds: run cheap, high-yield checks first.

#### Pipeline Cycle Time

Stages run sequentially, while jobs within a stage can run in parallel. If stage $s$ contains jobs with durations $t_{s,j}$, then:

$$T_{\text{pipeline}} = \sum_{s} \max_{j \in s} t_{s,j}$$

**Example**

Lint takes 2 minutes, build takes 6, a test stage runs three shards of 8, 5, and 7 minutes in parallel, and packaging takes 3. Then $T_{\text{pipeline}} = 2 + 6 + 8 + 3 = 19$ minutes. Rebalancing the test shards reduces the stage maximum, which is the only quantity that matters for latency. For sharding a test suite of total duration $T$ into $k$ shards, a first-order estimate is $t_{\text{shard}} \approx T/k + t_{\text{overhead}}$, where overhead covers environment startup and artifact transfer.

#### Cost of Flakiness

If each of $n$ tests independently fails spuriously with probability $p$ on a correct build, the probability that a correct build appears red is:

$$P(\text{red}) = 1 - (1-p)^n$$

With $p = 0.001$ and $n = 1000$, $P(\text{red}) \approx 0.632$. Even a seemingly negligible per-test flake rate makes the pipeline untrustworthy at scale, which is why flaky tests must be quarantined, tracked, and fixed rather than tolerated.

#### Scarce Resource Queueing

HIL benches and robots are limited resources. For arrival rate $\lambda$ of jobs, service rate $\mu$ per bench, and $c$ benches, utilization is:

$$\rho = \frac{\lambda}{c\mu}$$

If 12 HIL jobs arrive per hour and each bench completes 4 jobs per hour (15 minutes per job), then 3 benches give $\rho = 1.0$ (unstable), while 4 benches give $\rho = 0.75$. Waiting time grows sharply as $\rho \to 1$ (in the simple M/M/1 model, mean queue wait scales with $\rho/(1-\rho)$). Size bench capacity with headroom, and schedule heavy suites to run on merge to mainline or nightly rather than on every pull request.

#### Feature Flag Combinatorics

With $k$ independent boolean flags there are $2^k$ possible configurations. Ten flags give 1,024 combinations, which cannot all be tested. Limit flag count, remove flags promptly after rollout, and define which combinations are supported.

### Version Control and Branching

| Strategy | Description | Strengths | Risks | Robotics note |
| --- | --- | --- | --- | --- |
| Trunk-based development | Short-lived branches (or direct commits) merged to mainline at least daily | Minimal merge pain, best CI fit | Requires feature flags, strong automated tests | Preferred for software with good simulation coverage |
| GitHub Flow | Short feature branches, pull requests, deploy from main | Simple, review-friendly | Long-lived PRs drift | Works with branch protection and required checks |
| GitFlow | Long-lived develop and release branches | Explicit release stabilization | Delayed integration, merge conflicts | Sometimes imposed by long certification cycles |
| Release branches off trunk | Stabilization branches cut from main, fixes cherry-picked | Supports maintenance of fielded versions | Backport discipline needed | Common for supporting multiple fielded robot generations |

**Practices that make frequent integration safe**

- Require pull requests with at least one independent reviewer and passing required status checks.
- Keep changes small and cohesive; avoid mixing refactors with behavior changes.
- Use *branch by abstraction* or feature flags to merge incomplete work without enabling it.
- Use a merge queue or "rebase and re-test" strategy to avoid semantic merge conflicts where two individually green changes break each other.
- Version everything that affects behavior: code, ROS interface definitions, launch files, parameter files, and simulation worlds.

### Build Principles for Robotics Software

#### Reproducibility and Hermetic Builds

- Pin dependency versions (lockfiles, exact package versions, or vendored sources) and record them in the artifact's SBOM.
- Build inside containers or controlled sandboxes whose base images are pinned by digest rather than a mutable tag.
- Avoid network access during the compile step after dependency resolution.
- Remove embedded timestamps and nondeterministic ordering where bit-identical output is required.

#### Cross-Compilation and Multi-Architecture Builds

Robots commonly run on ARM64 edge computers while developers use x86-64 machines. Pipelines should build and test for each target architecture, using native runners, cross-toolchains with sysroots, or emulation. Emulated test runs can be slow and may mask timing behavior, so treat them as functional checks rather than timing evidence.

#### Artifact Types

| Artifact | Example | Notes |
| --- | --- | --- |
| Container image | Navigation stack runtime | Pin by digest, scan, sign |
| System image | Full OS image for the robot computer | Often built with Yocto or similar tools; supports A/B updates |
| Firmware binary | Motor controller firmware | Sign for secure boot; record linker map and toolchain version |
| Package | Debian package or ROS release package | Versioned with semantic versioning |
| Models and data | Perception model weights, maps | Version with data lineage and evaluation results |
| Configuration | Parameter bundles, safety-zone definitions | Version separately from code but couple via a manifest |

#### Release Manifest

A release manifest binds a set of artifacts into a tested, compatible whole. It is itself an artifact stored and promoted through the pipeline.

**Example**

```yaml
release: nav-stack-3.2.0
source:
  git_sha: 9f3c2ab
  pipeline_run: 48213
artifacts:
  - name: nav-stack-image
    reference: registry.example.com/robots/nav-stack
    digest: sha256:<image-digest>
  - name: motor-controller-fw
    version: 1.9.4
    sha256: <firmware-sha256>
  - name: perception-model
    version: 2024.11-r3
    sha256: <model-sha256>
compatibility:
  hardware_revisions: ["amr-rev-C", "amr-rev-D"]
  min_os_image: 5.4.0
  ros_distro: jazzy
evidence:
  sbom: sbom.cdx.json
  test_report: reports/release-3.2.0-summary.json
  signatures: signatures/
```

The `compatibility` block lets the deployment system refuse to install onto an unsupported hardware revision, which prevents a class of field failures caused by version skew.

#### Semantic Versioning

Semantic Versioning uses MAJOR.MINOR.PATCH. Increment MAJOR for incompatible interface changes, MINOR for backward-compatible features, and PATCH for backward-compatible fixes. For robot fleets, extend the idea to message and service interfaces: a node that publishes a changed message layout is a breaking change for subscribers even if the code compiles.

### Test Strategy

Tests form a ladder from cheap and fast to expensive and realistic. Each rung catches different defects.

| Level | Typical tools | Typical feedback time | Fidelity | Runs on |
| --- | --- | --- | --- | --- |
| Static analysis | Linters, clang-tidy, cppcheck, type checkers | Seconds to minutes | Low (no execution) | Any CI runner |
| Unit tests | GoogleTest, pytest, Catch2 | Seconds to minutes | Low to medium | Any CI runner |
| Component/integration | ROS 2 launch_testing, mocked drivers | Minutes | Medium | Container on CI runner |
| Simulation (SIL) | Gazebo, Isaac Sim, custom simulators | Minutes to hours | Medium (model-dependent) | CPU/GPU runners |
| Hardware-in-the-Loop | Test benches with real controllers | Tens of minutes to hours | High for interfaces and timing | Dedicated self-hosted runners |
| Field/soak testing | Test robots, pilot sites | Hours to weeks | Highest | Physical fleet |

Timings are typical orders of magnitude and vary widely by project.

#### Determinism in Simulation Tests

Simulation tests are valuable only if failures are reproducible. Practices:

- Seed every random number generator and record the seed in the test report.
- Use simulated time (e.g., ROS `use_sim_time`) and avoid wall-clock sleeps.
- Pin simulator, physics engine, and world-model versions.
- Define pass/fail criteria quantitatively (minimum clearance, time-to-goal, collision count) rather than by visual inspection.
- Run each scenario multiple times with different seeds where the system is stochastic, and evaluate statistical thresholds.
- Quarantine tests that fail intermittently into a separate non-blocking job, with an owner and deadline, rather than letting them erode the gate.

#### Example: Fast, Seeded Unit Test

**Example**

```python
# limiter.py
def limit_velocity(v: float, v_max: float) -> float:
    """Clamp a commanded velocity to [-v_max, +v_max]."""
    return max(-v_max, min(v_max, v))
```

```python
# test_limiter.py
import random

from limiter import limit_velocity


def test_output_never_exceeds_limit():
    rng = random.Random(1234)  # fixed seed makes failures reproducible
    for _ in range(1000):
        v = rng.uniform(-10.0, 10.0)
        assert abs(limit_velocity(v, v_max=1.5)) <= 1.5


def test_values_within_limit_pass_through():
    assert limit_velocity(0.7, v_max=1.5) == 0.7
```

Such tests run in milliseconds and belong in the commit stage. They verify the logic, not the real-time behavior on the target controller.

### Example: Multi-Stage Pipeline as Code

The following GitHub Actions workflow illustrates stages, caching of evidence, and environment-based approval. It is illustrative: action versions, container tags, rosdep behavior, and environment features vary by platform, plan, and image, so verify against current documentation.

**Example**

```yaml
name: robot-pipeline

on:
  push:
    branches: [main]
  pull_request:
    branches: [main]

concurrency:
  group: pipeline-${{ github.ref }}
  cancel-in-progress: ${{ github.event_name == 'pull_request' }}

permissions:
  contents: read

jobs:
  static-analysis:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - name: Lint and format checks
        run: |
          pip install pre-commit
          pre-commit run --all-files

  build-test:
    needs: static-analysis
    runs-on: ubuntu-latest
    container: ros:jazzy-ros-base
    steps:
      - uses: actions/checkout@v4
        with:
          path: src/nav_stack
      - name: Install dependencies
        run: |
          apt-get update
          rosdep update --rosdistro jazzy
          rosdep install --from-paths src --ignore-src -y --rosdistro jazzy
      - name: Build
        run: |
          . /opt/ros/jazzy/setup.sh
          colcon build --cmake-args -DCMAKE_BUILD_TYPE=RelWithDebInfo
      - name: Test
        run: |
          . /opt/ros/jazzy/setup.sh
          colcon test --return-code-on-test-failure
          colcon test-result --verbose
      - name: Upload test evidence
        if: always()
        uses: actions/upload-artifact@v4
        with:
          name: test-results-${{ github.sha }}
          path: build/*/test_results

  simulation:
    needs: build-test
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - name: Run scenario suite
        run: ./tools/run_sim_scenarios.sh --seed 1234 --report reports/sim.json
      - name: Upload simulation report
        if: always()
        uses: actions/upload-artifact@v4
        with:
          name: sim-report-${{ github.sha }}
          path: reports/sim.json

  package:
    needs: [build-test, simulation]
    if: github.ref == 'refs/heads/main'
    runs-on: ubuntu-latest
    permissions:
      contents: read
      packages: write
      id-token: write
    steps:
      - uses: actions/checkout@v4
      - name: Build, scan, sign, and publish image once
        run: ./tools/build_sign_publish.sh "${{ github.sha }}"

  deploy-staging:
    needs: package
    runs-on: ubuntu-latest
    environment: staging
    steps:
      - uses: actions/checkout@v4
      - name: Roll out release candidate to staging fleet
        run: ./tools/rollout.sh --ring staging --release "${{ github.sha }}"

  deploy-production:
    needs: deploy-staging
    runs-on: ubuntu-latest
    environment: production   # configure required reviewers on this environment
    steps:
      - uses: actions/checkout@v4
      - name: Staged production rollout
        run: ./tools/rollout.sh --ring production-staged --release "${{ github.sha }}"
```

Notes:

- The same SHA-identified artifact flows to every environment (build once, deploy many).
- `if: always()` on evidence upload preserves artifacts when tests fail, which helps diagnosis.
- The `production` environment is where a manual approval (Continuous Delivery) is configured; removing it would turn the pipeline into Continuous Deployment.
- `concurrency` cancels superseded pull request runs to conserve runner capacity.

### Example: HIL Stage with Exclusive Bench Access

HIL benches cannot run two jobs at once. GitLab CI's `resource_group` serializes jobs that share a physical resource.

**Example**

```yaml
stages: [build, hil]

hil-test:
  stage: hil
  tags: [hil-bench-a]          # routes to a self-hosted runner attached to the bench
  resource_group: hil-bench-a  # only one job at a time may use this bench
  script:
    - ./tools/flash.sh build/firmware.bin
    - ./tools/run_hil_suite.sh --report reports/hil.xml
  after_script:
    - ./tools/bench_safe_state.sh   # always return actuators to a safe state
  artifacts:
    when: always
    reports:
      junit: reports/hil.xml
    paths:
      - reports/
```

Design considerations for HIL runners:

- Treat the bench as shared, stateful infrastructure: reset it to a known state before and after each job.
- Ensure the bench has its own emergency stop and safe-state logic that does not depend on the pipeline.
- Isolate self-hosted runners with benches from untrusted code (for example, from forks), because a runner that executes arbitrary pull request code can command real actuators.
- Record bench identity, calibration status, and firmware versions as part of test evidence.

### Release and Deployment Strategies for Robots

| Strategy | Mechanism | Strengths | Limitations |
| --- | --- | --- | --- |
| Big-bang update | Update entire fleet at once | Simple | Largest blast radius; rarely appropriate |
| Rolling update | Update robots in batches | Limits simultaneous downtime | Mixed versions coexist; interface compatibility required |
| Canary / ring rollout | Release to a small group, widen with health checks | Early detection with limited impact | Requires telemetry and automated halting |
| Blue/green (A/B partitions) | Install to inactive partition, switch on reboot, fall back on failure | Fast, safe rollback | Needs storage for two images |
| Shadow mode | New software runs alongside the old, outputs compared but not acted on | Evaluates behavior on real data safely | Requires compute headroom; limited for closed-loop effects |
| Feature flags | Ship disabled, enable per robot or site | Decouples deployment from release | Combinatorial testing burden; flag debt |

```mermaid
flowchart TD
    A["Release candidate artifact"] --> B["Ring 0: lab robots and simulation fleet"]
    B --> C{"Health checks pass?"}
    C -->|no| R["Rollback and open incident"]
    C -->|yes| D["Ring 1: pilot site, small share of fleet"]
    D --> E{"Soak period complete and metrics within thresholds?"}
    E -->|no| R
    E -->|yes| F["Ring 2: broader fleet"]
    F --> G{"Metrics within thresholds?"}
    G -->|no| R
    G -->|yes| H["Ring 3: full fleet"]
    R --> I["Fix forward or revert, then re-enter the pipeline"]
```

#### OTA Update Safeguards

- **Safe-state precondition.** Install only when the robot is idle or docked, battery level is sufficient, and no safety-relevant task is active.
- **Atomic installs.** Use A/B partitions or equivalent so a failed install cannot leave the robot unbootable. Update frameworks such as Mender, RAUC, and SWUpdate implement variations of this pattern.
- **Health confirmation.** After boot, the new version must pass self-checks within a time limit or the system automatically reverts.
- **Signed updates.** The device verifies signatures before installing; keys are protected and rotatable.
- **Interface compatibility.** During rolling updates, old and new versions must interoperate on shared messages, maps, and fleet-management APIs. Additive, versioned interface changes make this tractable.
- **Kill switch.** Operators can halt a rollout and pin affected robots to a version.
- **Bandwidth and scheduling.** Use delta updates, resumable transfers, and update windows aligned with customer operations.

### Safety-Critical and Regulated Contexts

CI and CD are compatible with functional safety standards, but the interpretation changes:

- **Continuous integration** applies fully. Automated builds and tests strengthen the evidence for verification.
- **Continuous delivery** applies as continuous *release readiness*. The pipeline produces a release candidate with an evidence bundle (test reports, traceability, static analysis results, SBOM, signed artifacts).
- **Release to safety-rated fleets** is typically a controlled event with independent review, impact analysis, and approval. The pipeline automates the evidence and mechanics, while a qualified person or body makes the release decision. Requirements depend on the applicable standard and integrity level, so consult the governing text.
- **Change classification** helps. Low-risk changes (e.g., logging text, non-safety UI) can use a faster path, while changes touching safety functions follow a stricter path with additional gates.
- **Tool qualification.** If pipeline tools can introduce or fail to detect errors in safety-related software, standards may require them to be classified or qualified.
- **Separation.** Keep safety-rated code and its pipeline stages clearly separated from non-safety code, with controls that prevent unreviewed changes from crossing the boundary.
- **Traceability as a pipeline output.** Generate requirement-to-test traceability reports automatically on each run so evidence is current rather than reconstructed before an audit.

### Security and Supply Chain in the Pipeline

The pipeline has privileged access to source, secrets, signing keys, and the fleet, which makes it a high-value target.

| Control | Practice |
| --- | --- |
| Least privilege | Declare minimal token permissions per job; separate build credentials from deploy credentials |
| Short-lived credentials | Prefer identity federation (OIDC) over long-lived static secrets where the platform supports it |
| Branch protection | Require reviews and status checks; restrict who can bypass and audit those exceptions |
| Pinned dependencies | Pin third-party actions, base images, and packages to immutable references (commit SHAs or digests) |
| Artifact signing | Sign images and firmware; verify signatures at deployment and on the device |
| SBOM and vulnerability scanning | Generate an SBOM per build and triage findings before promotion |
| Provenance | Record how, where, and from what source an artifact was built (SLSA-style provenance attestations) |
| Runner isolation | Use ephemeral runners for untrusted code; never run untrusted pull request code on runners attached to hardware or secrets |
| Secret hygiene | Keep secrets out of logs and repositories; scan commits for leaked secrets |

### Environments and Configuration

| Environment | Purpose | Typical contents |
| --- | --- | --- |
| Developer workstation / local sim | Rapid iteration | Local simulator, mocked hardware |
| CI simulation | Automated regression | Containerized simulator with pinned worlds |
| HIL bench | Interface and timing validation | Real controller, simulated plant |
| Staging fleet | Deployment and soak validation | Robots in a lab or test site, production-like OTA path |
| Pilot fleet | Limited real-world exposure | Selected customer sites |
| Production fleet | Full operation | All deployed robots |

**Configuration principles**

- Separate code from configuration, but version both and bind them through a manifest.
- Treat per-site data (maps, zone definitions, calibration) as controlled configuration with validation checks (schema validation, range checks, safety-limit checks) in the pipeline.
- Prevent environment drift by defining environments declaratively (infrastructure as code, immutable images, GitOps-style reconciliation where applicable).
- Never let a manual hotfix on a robot become the only copy of a change; route it back through version control.

### Metrics and Feedback

#### DORA Metrics

| Metric | Definition | Formula |
| --- | --- | --- |
| Deployment frequency | How often changes reach production | $f = N_{\text{deploys}} / T_{\text{window}}$ |
| Lead time for changes | Time from commit to running in production | $T_{\text{lead}} = t_{\text{deploy}} - t_{\text{commit}}$ |
| Change failure rate | Share of deployments causing a failure needing remediation | $\text{CFR} = N_{\text{failed}} / N_{\text{deploys}}$ |
| Time to restore | Time to recover from a failed deployment or incident | $T_{\text{restore}} = t_{\text{restored}} - t_{\text{failure}}$ |

Recent DORA publications have refined terminology (for example, "failed deployment recovery time") and added related measures such as rework rate, so check current DORA documentation when aligning to the latest definitions. For robot fleets, define "deployment" carefully (per robot, per ring, or per release) and apply the definition consistently.

#### Pipeline Health Metrics

- Median and 95th-percentile pipeline duration.
- Queue time for runners and HIL benches.
- Flaky test rate and quarantine backlog size.
- Time to fix a broken mainline.
- Build success rate on mainline.
- Escaped defects (issues found in the field that earlier stages should have caught).

**Caution:** Metrics become targets and can be gamed. Use them for diagnosing bottlenecks, not for ranking individuals.

#### Example: Computing DORA Metrics

**Example**

```python
from datetime import datetime
from statistics import mean, median

FMT = "%Y-%m-%dT%H:%M"

deployments = [
    {"id": "d1", "commit": "2026-09-01T09:00", "deploy": "2026-09-01T15:00", "failed": False, "restored": None},
    {"id": "d2", "commit": "2026-09-02T10:00", "deploy": "2026-09-03T10:00", "failed": True,  "restored": "2026-09-03T12:00"},
    {"id": "d3", "commit": "2026-09-04T08:00", "deploy": "2026-09-04T14:00", "failed": False, "restored": None},
    {"id": "d4", "commit": "2026-09-07T09:00", "deploy": "2026-09-07T21:00", "failed": False, "restored": None},
]


def hours(start: str, end: str) -> float:
    delta = datetime.strptime(end, FMT) - datetime.strptime(start, FMT)
    return delta.total_seconds() / 3600


def dora(records: list[dict], window_days: int) -> dict:
    lead = [hours(d["commit"], d["deploy"]) for d in records]
    failed = [d for d in records if d["failed"]]
    restore = [hours(d["deploy"], d["restored"]) for d in failed]
    return {
        "deployments": len(records),
        "deploys_per_day": round(len(records) / window_days, 2),
        "lead_time_h_median": round(median(lead), 1),
        "lead_time_h_mean": round(mean(lead), 1),
        "change_failure_rate": round(len(failed) / len(records), 2),
        "time_to_restore_h_mean": round(mean(restore), 1) if restore else None,
    }


if __name__ == "__main__":
    import json
    print(json.dumps(dora(deployments, window_days=7), indent=2))
```

**Output**

```json
{
  "deployments": 4,
  "deploys_per_day": 0.57,
  "lead_time_h_median": 9.0,
  "lead_time_h_mean": 12.0,
  "change_failure_rate": 0.25,
  "time_to_restore_h_mean": 2.0
}
```

The median (9.0 hours) is lower than the mean (12.0 hours) because one slow change skews the mean. Medians and percentiles describe typical experience better than means for skewed distributions. This script simplifies lead time by pairing each deployment with a single commit; real implementations attribute every commit included in a deployment.

#### Closing the Feedback Loop

- Fleet telemetry (error rates, safety stops, localization failures, battery behavior, update success) feeds automated rollout halting and post-release analysis.
- Field incidents become new regression scenarios in the simulation suite, so each failure strengthens the pipeline.
- Post-incident reviews target process and pipeline gaps rather than individual blame.

### Tooling Landscape

| Category | Examples |
| --- | --- |
| CI/CD orchestrators | GitHub Actions, GitLab CI/CD, Jenkins, Buildkite, CircleCI, Azure Pipelines, Tekton |
| Build systems | CMake, colcon, Bazel, Make, Yocto (for system images) |
| Containers and registries | Docker/BuildKit, OCI registries |
| ROS release tooling | bloom, ROS build farm |
| Static analysis | clang-tidy, cppcheck, commercial MISRA/AUTOSAR analyzers |
| Simulation | Gazebo, NVIDIA Isaac Sim, Webots, custom simulators |
| Policy and compliance | Open Policy Agent, Conftest |
| Artifact signing and provenance | Sigstore/cosign, in-toto attestations |
| OTA frameworks | Mender, RAUC, SWUpdate, balena |
| GitOps controllers | Argo CD, Flux (typically for container-orchestrated edge or cloud components) |

Tool choice matters less than adherence to the principles; most of these capabilities can be assembled in several ways.

### Common Anti-Patterns

| Anti-pattern | Why it harms | Remedy |
| --- | --- | --- |
| Long-lived feature branches | Late, painful integration; hidden conflicts | Trunk-based development with feature flags |
| Rebuilding per environment | The tested binary differs from the deployed binary | Build once, promote immutable artifacts |
| Ignoring a red build | Normalizes failure; masks new regressions | Stop-the-line policy; automatic notification and ownership |
| Flaky tests tolerated | Pipeline loses credibility | Quarantine, owner, deadline, root-cause fixes |
| Manual deployment steps | Error-prone, unrepeatable | Script and rehearse the entire deployment path |
| Slow monolithic pipeline | Developers avoid committing | Parallelize, shard, cache, order checks by cost and yield |
| Testing only in simulation | Sim-to-real gap hides timing and hardware faults | Add HIL and staged field validation |
| Shared mutable test benches without reset | Order-dependent, irreproducible results | Reset to a known state per job; serialize access |
| Secrets in repositories or logs | Credential compromise | Secret manager, scanning, short-lived credentials |
| Pipeline bypass for "urgent" fixes | Unverified code reaches robots | Defined emergency path that still runs critical gates |
| Configuration edited on live robots | Drift and unreproducible state | Configuration in version control, applied through the pipeline |
| Flags never removed | Combinatorial complexity and dead code | Flag lifecycle with expiry dates |
| Treating metrics as quotas | Gaming and hidden problems | Use metrics diagnostically |
| Pipeline owned by a single person | Bus factor and neglect | Shared ownership and pipeline-as-code review |

### Adoption Roadmap

| Level | Capabilities | Next step |
| --- | --- | --- |
| 1. Basic automation | Version control, scripted build, tests run manually | Run build and unit tests on every commit |
| 2. Continuous Integration | Automated build/test on every change, required reviews, visible status | Add static analysis, coverage, and artifact storage |
| 3. Integrated testing | Simulation and integration suites gating merges, flake tracking | Add HIL stage with managed bench capacity |
| 4. Continuous Delivery | Signed release candidates, release manifests, automated staging deployment, rehearsed rollback | Add staged rollout rings and fleet telemetry gates |
| 5. Optimized delivery | Automated health-based promotion, feature-flag governance, evidence bundles generated per release | Continuously tune based on DORA and pipeline metrics |

### Worked Scenario: Delivering a Navigation Update to a Warehouse Fleet

**Context.** A team maintains the navigation stack for autonomous mobile robots (AMRs) operating in customer warehouses. They want weekly releases with low risk.

**Step 1: Integration discipline.** Developers work on short-lived branches and open pull requests. Branch protection requires one independent review and passing checks before merge.

**Step 2: Commit stage (about 10 minutes).** Formatting, linting, static analysis, compilation for x86-64 and ARM64, and unit tests run. A failure blocks merge.

**Step 3: Simulation stage.** A scenario suite runs with fixed seeds: narrow aisles, dynamic obstacles, blocked paths, and sensor dropout injection. Pass criteria include zero collisions and a minimum clearance of the configured safety margin. Results are archived as evidence.

**Step 4: Packaging on merge to main.** The pipeline builds the container image once, generates an SBOM, scans dependencies, signs the image, and creates a release manifest that records compatible hardware revisions.

**Step 5: HIL stage.** The signed artifact is flashed on a bench. Tests verify sensor interface timing, watchdog behavior, and protective-stop response. The bench job is serialized with a resource lock and returns the bench to a safe state afterwards.

**Step 6: Staging fleet.** The release candidate is deployed to lab robots via the production OTA path. The team verifies install, health confirmation, forced-failure rollback, and a multi-hour soak run.

**Step 7: Approval and staged rollout.** A release manager reviews the evidence bundle and approves. Rollout proceeds through rings: pilot site first, then a larger share, then the full fleet. Each ring requires health metrics (e.g., safety-stop rate, localization-loss rate, update success rate) to stay within thresholds for a soak period. A threshold breach halts the rollout and triggers automatic revert on affected robots.

**Step 8: Learning loop.** A field issue found at the pilot site is reproduced in simulation, added to the regression suite, fixed, and re-released through the same pipeline. The team reviews lead time and change failure rate monthly to find bottlenecks.

### Practical Checklist

- All source, configuration, and pipeline definitions are version controlled.
- Every mainline commit triggers an automated build and test run.
- The commit stage completes quickly enough for developers to wait for it.
- Broken mainline builds are fixed or reverted promptly, with clear ownership.
- Tests are deterministic, seeded, and use simulated time; flaky tests are quarantined and tracked.
- Artifacts are built once, signed, versioned, and promoted unchanged through environments.
- A release manifest binds compatible software, firmware, models, and configuration.
- HIL benches are scheduled, isolated, reset between jobs, and sized with capacity headroom.
- Deployment uses the same mechanism in staging and production, with automated health checks and rehearsed rollback.
- Rollouts are staged with telemetry-based halting and a kill switch.
- Safety-related changes follow a stricter, evidence-backed release path.
- Pipeline credentials are least-privilege and short-lived; dependencies are pinned; SBOMs are generated.
- Delivery metrics are tracked and reviewed for improvement, not for ranking people.

### Conclusion

CI and CD principles turn software delivery from an occasional, risky event into a continuous, well-instrumented routine. Continuous Integration keeps the mainline healthy through frequent merging and fast automated feedback. Continuous Delivery keeps every change releasable by pushing it through a single, automated pipeline that builds artifacts once and accumulates evidence at each stage. For robotics and automation, the pipeline must extend beyond conventional unit tests to include simulation, hardware-in-the-loop validation, signed artifacts, staged fleet rollouts, and safe update mechanics. In safety-critical settings, automation produces the evidence and executes the mechanics, while explicit, accountable release decisions remain in place. Teams that apply these principles with disciplined measurement tend to ship smaller, safer changes more often, and recover from problems faster.

**Related Topics**

- Pipeline Design and Quality Gates
- Build Systems and Reproducible Builds (colcon, CMake, Bazel, Yocto)
- Simulation-Based Testing and Scenario Management
- Hardware-in-the-Loop Test Infrastructure and Bench Scheduling
- Containerization and Multi-Architecture Builds for Edge Devices
- Over-the-Air Update Architectures and Rollback Mechanisms
- Feature Flags and Progressive Delivery
- GitOps and Declarative Fleet Management
- Software Supply Chain Security (SBOM, Signing, SLSA)
- Test Flakiness Detection and Quarantine
- Observability and Fleet Telemetry for Release Health
- DORA Metrics and Delivery Performance Analysis
- Safety Evidence Generation and Release Gating for Regulated Robots
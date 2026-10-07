## Continuous Integration and Continuous Testing Pipelines


### Overview

Continuous Integration (CI) is the software engineering practice of merging all developers' working copies into a shared mainline frequently — typically multiple times per day — with each merge automatically built and verified. Continuous Testing (CT) extends CI by embedding automated test execution as an inseparable stage of that pipeline, so that every integration event produces immediate, objective evidence of whether the system still satisfies its specified behavior. Within V&V, CI/CT pipelines are the primary *mechanism* by which verification activities (does the build conform to specification) are executed repeatedly and consistently, and increasingly a channel through which validation signals (staging/UAT results) are also captured.

### Distinguishing CI, CT, CD, and Continuous Deployment

These terms are frequently conflated but represent distinct scope boundaries:

- **Continuous Integration (CI)**: Automated build + compile + fast verification (typically unit tests, lint, static analysis) on every commit to shared mainline.
- **Continuous Testing (CT)**: The practice of executing the full appropriate test suite (unit, integration, system, non-functional) at each relevant pipeline stage, not just at the CI entry point — CT is often described as "shifting testing left and right" across the whole delivery lifecycle.
- **Continuous Delivery**: Extends CI so that every change that passes the pipeline is automatically packaged into a release-ready, deployable artifact, with deployment to production requiring a manual approval gate.
- **Continuous Deployment**: Extends Continuous Delivery so that every change passing all pipeline stages deploys to production automatically, with no manual gate.

```mermaid
graph LR
    subgraph CI["Continuous Integration"]
        A[Commit] --> B[Build]
        B --> C[Unit Tests]
    end
    subgraph CT["Continuous Testing"]
        C --> D[Integration Tests]
        D --> E[System/E2E Tests]
        E --> F[Non-Functional Tests]
    end
    subgraph CDel["Continuous Delivery"]
        F --> G[Package Artifact]
        G --> H{Manual Approval}
    end
    subgraph CDep["Continuous Deployment"]
        H -- approved --> I[Auto-Deploy Production]
    end
```

### Pipeline Stage Architecture

A representative CI/CT pipeline structures stages so that cheaper, faster checks run first, giving developers the quickest possible feedback while reserving expensive checks for later stages ("fail fast" ordering).

1. **Source/trigger stage**: A commit, pull request, or merge event triggers the pipeline via a webhook (e.g., GitHub Actions, GitLab CI, Jenkins).
2. **Static analysis / lint stage**: Style, type-checking, and static defect detection (e.g., ESLint, mypy, SonarQube, Clang-Tidy) run before any test execution, catching cheap-to-fix issues immediately.
3. **Build/compile stage**: Produces the artifact under test; a failed build halts the pipeline immediately since no meaningful testing can proceed.
4. **Unit test stage**: Fast, isolated tests run against the built artifact; typically completes in seconds to low minutes.
5. **Integration test stage**: Tests against real or containerized dependencies (databases, message queues); often uses ephemeral environments (e.g., Testcontainers, Docker Compose) spun up per run.
6. **System/E2E test stage**: Full-stack verification against a deployed instance, often in a dedicated ephemeral or staging environment.
7. **Non-functional test stage**: Performance, load, and security scanning (e.g., OWASP ZAP, k6, Locust) — often run less frequently (nightly) due to cost/duration.
8. **Artifact packaging and publishing**: Produces a versioned, immutable build artifact (container image, binary, package) stored in a registry.
9. **Reporting and traceability**: Test results are published in structured formats (JUnit XML, SARIF) and, in regulated V&V contexts, mapped back to requirement IDs for audit evidence.

### Quality Gates

A **quality gate** is a defined pass/fail criterion at a pipeline stage boundary that blocks progression when unmet. Typical gate criteria include:

- Build success (zero compile errors)
- Minimum code coverage threshold (e.g., ≥80% branch coverage)
- Zero critical/high-severity static analysis findings
- All unit and integration tests passing
- No newly introduced security vulnerabilities above a severity threshold (via SAST/SCA tooling)

**Key Points**

- Gates should be calibrated to stage cost: early gates (lint, unit tests) can reasonably block every commit; expensive gates (full E2E, performance) are often applied only at merge-to-mainline or release-candidate boundaries to avoid bottlenecking developer velocity.
- Overly strict early gates create friction that teams route around (e.g., disabling tests); overly lax gates let defects reach expensive-to-fix later stages — gate calibration is itself a V&V risk-management decision.

### Example: GitHub Actions CI/CT Pipeline

```yaml
name: CI-CT Pipeline

on:
  pull_request:
    branches: [main]
  push:
    branches: [main]

jobs:
  static-analysis:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - name: Lint
        run: npm run lint

  unit-tests:
    needs: static-analysis
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - run: npm ci
      - run: npm run test:unit -- --coverage
      - name: Enforce coverage threshold
        run: npx nyc check-coverage --branches 80

  integration-tests:
    needs: unit-tests
    runs-on: ubuntu-latest
    services:
      postgres:
        image: postgres:16
        env:
          POSTGRES_PASSWORD: test
        ports: ["5432:5432"]
    steps:
      - uses: actions/checkout@v4
      - run: npm ci
      - run: npm run test:integration

  e2e-tests:
    needs: integration-tests
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - run: npm ci
      - run: npx playwright install --with-deps
      - run: npm run test:e2e
      - name: Publish JUnit report
        if: always()
        uses: actions/upload-artifact@v4
        with:
          name: e2e-results
          path: test-results/junit.xml
```

Each job depends (`needs:`) on the prior stage succeeding, enforcing fail-fast ordering; ephemeral service containers (Postgres) provide integration fidelity without a persistent shared environment, avoiding cross-run state pollution.

### CI/CT for Robotics and Embedded Systems

Robotics pipelines introduce constraints not present in typical web/service pipelines:

- **Cross-compilation stages**: Builds must target the deployment architecture (e.g., ARM for embedded controllers), often via containerized cross-toolchains distinct from the CI runner's native architecture.
- **Simulation-in-CI**: Headless Gazebo or similar simulators run within the pipeline to execute system-level behavioral tests without physical hardware, using tools such as `launch_testing` in ROS 2 to assert on topic messages and node lifecycle events.
- **Hardware-in-the-Loop (HIL) stages**: Where feasible, a subset of pipeline runs (often nightly rather than per-commit, due to physical resource contention) execute against a dedicated HIL rig, providing higher-fidelity verification than pure simulation.
- **Timing and determinism concerns**: Unlike typical service software, robotics control loops carry real-time constraints; CI verification may need to assert on timing bounds (e.g., worst-case execution time), which is a fundamentally different oracle class than functional correctness assertions.

[Inference] Because physical or simulated hardware resources are typically far more constrained than commodity CI compute, robotics organizations commonly tier their pipelines — fast simulation-only checks per commit, full HIL verification on a reduced cadence — though the specific cadence depends on available rig capacity and program risk tolerance.

### Continuous Testing Metrics and Observability

- **Mean Time to Feedback (MTTF)**: Elapsed time from commit to first pipeline result; a key CT efficiency metric.
- **Flaky test rate**: Proportion of test failures not attributable to a genuine code defect (re-run passes without code change); tracked to protect trust in gate signals.
- **Escape rate**: Defects found in later stages (staging, production) that earlier automated stages should have caught — a direct measure of pipeline verification effectiveness.
- **Pipeline duration trend**: Tracked over time since test suite growth tends to increase pipeline duration; sustained increases motivate parallelization or test selection strategies.

### Common Pitfalls

- Running all test levels serially without parallelization, causing pipeline durations to balloon as the suite grows
- Treating a green pipeline as equivalent to "release ready" without accounting for gate coverage gaps (e.g., missing non-functional or security gates)
- Sharing mutable state (a persistent test database) across concurrent pipeline runs, causing nondeterministic cross-run failures
- Under-provisioning HIL/simulation resources in robotics CI, forcing teams to skip higher-fidelity stages under time pressure

### Related Topics

- Test Automation Frameworks and Strategy
- Code Coverage Metrics (Statement, Branch, MC/DC)
- Static Application Security Testing (SAST) in Pipelines
- Ephemeral Test Environments and Testcontainers
- Hardware-in-the-Loop (HIL) Testing for Robotics
- Flaky Test Detection and Quarantine Strategies
- Release Engineering and Deployment Gates
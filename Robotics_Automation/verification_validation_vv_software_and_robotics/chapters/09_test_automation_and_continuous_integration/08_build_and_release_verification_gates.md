## Build and Release Verification Gates

### Overview

A build and release verification gate is a formally defined checkpoint in the software delivery pipeline at which an artifact must satisfy specific, objective pass/fail criteria before it is permitted to proceed to the next stage — from build, through test, to packaging, and ultimately to release. Gates are the mechanism by which continuous verification activities (covered in Continuous Integration and Continuous Testing Pipelines) become *binding* decisions rather than merely informational reports. Within V&V, gates operationalize the principle that a system should not advance toward deployment while known, unaddressed verification failures exist — they convert distributed test/analysis results into a single authoritative go/no-go signal at each stage boundary.

### Gate vs. Report: The Core Distinction

**Key Points**

- A **report** (test results, coverage percentage, static analysis findings) is informational — it describes the state of the artifact but does not, by itself, prevent further action.
- A **gate** consumes one or more reports and applies a defined threshold or rule set to produce a binding decision: block progression, or allow it.
- The same underlying data (e.g., "82% branch coverage") can be reported without being gated; making it a *gate* is a deliberate organizational decision that this criterion is a mandatory precondition, not merely a metric to monitor.

```mermaid
flowchart TD
    A[Build Artifact] --> B[Gate 1: Build Success]
    B -->|Fail| Z[Blocked]
    B -->|Pass| C[Gate 2: Unit Test Pass + Coverage Threshold]
    C -->|Fail| Z
    C -->|Pass| D[Gate 3: Static Analysis / Security Scan]
    D -->|Fail| Z
    D -->|Pass| E[Gate 4: Integration/System Test Pass]
    E -->|Fail| Z
    E -->|Pass| F[Gate 5: Non-Functional Thresholds]
    F -->|Fail| Z
    F -->|Pass| G[Release Candidate Approved]
    G --> H[Gate 6: Manual/Compliance Sign-off]
    H -->|Reject| Z
    H -->|Approve| I[Released]
```

### Categories of Gates by Pipeline Stage

**Build gates**

The most fundamental gate: the artifact must compile/build successfully. A failed build halts the pipeline immediately, since no downstream verification is meaningful against a non-existent artifact.

**Test gates**

Require specified test suites (unit, integration, system) to pass at defined stages. Distinct test gates are commonly applied at different pyramid levels with different strictness — e.g., 100% unit test pass required per-commit, while a small number of known-flaky E2E tests might be quarantined from the blocking gate (see Flaky Test Detection and Management).

**Coverage gates**

Enforce a minimum code coverage threshold (statement, branch, or MC/DC depending on criticality domain) as a precondition for merge or release. Coverage gates are typically applied as a *floor* (must not regress below threshold) rather than requiring continuous increase, to avoid penalizing legitimate code that is difficult to cover (e.g., defensive error-handling paths).

**Static analysis / security gates**

Block progression on critical-severity SAST findings, newly introduced high-severity SCA (dependency vulnerability) findings, or coding-standard violations (e.g., MISRA) in safety-critical contexts.

**Non-functional gates**

Enforce performance, load, or resource-usage thresholds (e.g., API p99 latency below a defined bound, memory footprint below a limit) — verifying quality attributes that functional test pass/fail alone does not capture.

**Traceability gates**

In regulated V&V domains, may require that every specified requirement maps to at least one passing verification test before a release candidate is approved — directly enforcing the completeness of the Requirements Traceability Matrix (RTM) as a release precondition, not merely a reporting artifact.

**Manual/compliance sign-off gates**

Not all gates are fully automatable. Regulatory approval, security review sign-off, or product-owner acceptance may be required as a final human-in-the-loop gate before production release, particularly for safety-critical or regulated systems (e.g., DO-178C, ISO 26262, FDA software-as-medical-device contexts).

### Gate Criteria Design Considerations

**Threshold calibration**: Setting a gate threshold too strictly (e.g., 100% coverage required) can create pressure to write low-value tests purely to satisfy the metric, or to disable the gate entirely under delivery pressure — undermining the gate's actual verification intent. Setting it too loosely provides false assurance. [Inference] Threshold values are generally most defensible when derived from a documented risk analysis (criticality of the component, historical defect density) rather than an arbitrary round-number target, though the specific derivation method varies by organization and applicable standard.

**Gate placement cost-tiering**: Cheap, fast gates (build success, unit test pass, lint) are commonly applied per-commit or per-pull-request, blocking merge immediately. Expensive gates (full E2E suite, performance/load testing, HIL verification in robotics contexts) are often applied only at less frequent checkpoints — merge-to-mainline, nightly builds, or release-candidate cutting — to avoid making every commit prohibitively slow to verify.

**Hard gates vs. soft gates (warnings)**: A **hard gate** blocks progression outright on failure. A **soft gate** surfaces a warning or requires explicit override/justification but does not automatically block — used for newly introduced checks during a transition period, or for criteria where false positives are still common enough that outright blocking would be disruptive (see the static/dynamic analysis discussion of baseline-exception handling for legacy findings).

### Example: Multi-Gate CI/CD Configuration

```yaml
# .github/workflows/release-gates.yml
name: Release Gate Pipeline

jobs:
  build-gate:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - run: npm ci && npm run build

  coverage-gate:
    needs: build-gate
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - run: npm run test:unit -- --coverage
      - name: Enforce coverage floor
        run: npx nyc check-coverage --branches 80 --lines 85

  security-gate:
    needs: build-gate
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - name: Run SAST scan
        run: semgrep --config=auto --error --severity ERROR
      - name: Dependency vulnerability scan
        run: npm audit --audit-level=high

  traceability-gate:
    needs: [coverage-gate, security-gate]
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - name: Verify all requirements have mapped tests
        run: python scripts/check_rtm_completeness.py --min-coverage 100

  release-candidate:
    needs: traceability-gate
    runs-on: ubuntu-latest
    environment:
      name: release-approval  # Requires manual reviewer approval in GitHub environment protection rules
    steps:
      - name: Package release artifact
        run: npm run package
      - name: Publish artifact
        run: npm publish --tag release-candidate
```

The `environment: release-approval` construct ties the final packaging step to a manual sign-off gate configured at the repository/organization level, combining automated gates (coverage, security, traceability) with a required human approval gate before artifact publication.

### Gates in Robotics Release Pipelines

Robotics and embedded release pipelines commonly layer additional gate categories beyond typical software releases:

- **Cross-compilation success gate**: The artifact must successfully build for the target embedded/deployment architecture, not merely the CI host architecture.
- **Simulation-based behavioral gate**: A release candidate must pass a defined battery of Gazebo-simulated scenario tests (e.g., specific obstacle-avoidance or navigation benchmarks) before being eligible for physical deployment consideration.
- **HIL verification gate**: For safety-relevant releases, passing a Hardware-in-the-Loop test subset is often a mandatory precondition distinct from and in addition to pure simulation gates, given HIL's higher fidelity to actual deployed hardware behavior.
- **Timing/real-time constraint gate**: Verification that control loop execution remains within specified worst-case timing bounds, a quality attribute gate specific to real-time robotic control software.

### Gate Failure Handling and Override Policy

**Key Points**

- A defined **override/exception process** for hard gates is common practice (rather than gates being entirely inviolable), but overrides should require explicit justification, be logged, and typically require authorization from a role with appropriate accountability (e.g., a tech lead or release manager) — an unlogged, silent override defeats the gate's purpose as verification evidence.
- Gate failure should route to actionable diagnostic output (which specific test/check failed and why) rather than a bare pass/fail signal, since gates that fail without clear diagnostic context tend to be worked around rather than fixed.

### Common Pitfalls

- Defining gates but never actually wiring them to block pipeline progression (i.e., publishing a report without a corresponding enforcement mechanism), giving a false sense of verification rigor
- Setting coverage or static analysis thresholds so strictly that teams route around the gate (disabling checks, force-merging) rather than genuinely improving verification quality
- Allowing informal, unlogged overrides of hard gates, which erodes the gate's value as an audit trail in regulated V&V contexts
- Applying identical gate strictness and cadence to every pipeline stage regardless of cost, causing either prohibitively slow per-commit feedback or insufficiently verified releases

### Related Topics

- Continuous Integration and Continuous Testing Pipelines
- Automated Static and Dynamic Analysis in CI
- Code Coverage Metrics (Statement, Branch, MC/DC)
- Requirements Traceability Matrix (RTM) Construction
- Hardware-in-the-Loop (HIL) Testing for Robotics
- Release Engineering and Deployment Strategies
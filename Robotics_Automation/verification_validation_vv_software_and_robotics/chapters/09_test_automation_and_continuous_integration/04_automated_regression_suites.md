## Automated Regression Suites

### Overview

A regression suite is a curated collection of automated tests specifically maintained to detect regressions — cases where a previously working behavior breaks as a side effect of an unrelated code change. Unlike a general test suite (which may include exploratory, feature-specific, or one-off validation tests), a regression suite is defined by its *purpose*: it exists to be re-executed continuously against every future change, accumulating coverage over the system's lifetime. Within V&V, the regression suite is the primary artifact that operationalizes the claim "previously verified requirements remain satisfied," making it central to maintaining verification validity across the software or robotic system's evolution.

### Regression Suite vs. General Test Suite

**Key Points**

- A regression suite is a *subset selection and maintenance discipline* applied to tests, not a distinct technical framework — the same unit, integration, and E2E frameworks covered under Test Automation Frameworks and Strategy are the implementation vehicles.
- Tests enter the regression suite deliberately: typically when they verify a requirement, or when they are written specifically to reproduce and lock down a previously found defect (a **regression test** in the narrowest sense).
- Tests can be *retired* from a regression suite when the functionality they cover is deprecated, but should rarely be silently deleted merely because they are inconvenient — doing so quietly reduces verification coverage without a corresponding risk reassessment.

### Sources of Regression Test Cases

1. **Requirement-derived tests**: Directly generated from specified requirements during initial feature development; their presence in the regression suite is what continuously re-verifies "requirement still satisfied."
2. **Defect-derived tests**: Written when a bug is fixed, encoding the specific failure scenario so the same defect class cannot silently reappear (a "bug once found, never again" discipline).
3. **Risk-derived tests**: Added proactively around code identified as high-risk via FMEA, code churn analysis, or historical defect density, even absent a specific prior failure.

```mermaid
flowchart TD
    A[New Requirement Implemented] --> B[Requirement-Derived Test Added]
    C[Defect Found in Production/QA] --> D[Root Cause Identified]
    D --> E[Defect-Derived Test Added]
    F[Risk Analysis / FMEA] --> G[Risk-Derived Test Added]
    B --> H[Regression Suite]
    E --> H
    G --> H
    H --> I[Executed on Every Relevant Change]
    I --> J{Pass?}
    J -- Fail --> K[Regression Detected — Block/Flag]
    J -- Pass --> L[Verification Evidence Retained]
```

### Suite Composition Across the Test Pyramid

A regression suite is not a single flat collection — it is stratified across the test automation pyramid's levels, with each level contributing regression coverage at a different granularity and execution cost:

- **Unit-level regression tests**: The bulk of the suite by count; re-verify isolated logic correctness on every commit due to their low execution cost.
- **Integration-level regression tests**: Re-verify component interaction contracts (e.g., a service correctly persists to its database schema); run less frequently than unit tests but still commonly per-merge.
- **System/E2E-level regression tests**: Re-verify complete workflows; typically the smallest subset by count due to cost, reserved for the highest-value user/mission-critical paths.

[Inference] A commonly cited allocation guideline mirrors the pyramid shape itself (majority unit-level, moderate integration-level, minority E2E-level), though the appropriate ratio for a given system depends on its architecture and the relative defect-detection value each level has historically provided — this is not a fixed universal rule.

### Suite Maintenance Strategies

**Selective execution (test selection / impact analysis)**: Rather than running the entire regression suite on every commit, tooling can determine which tests are *affected* by a given code diff (via static call-graph analysis or historical execution-to-file mapping) and run only that subset for fast feedback, reserving full-suite execution for merge-gate or scheduled runs.

**Suite pruning and triage**: As a regression suite grows over a project's lifetime, some tests become redundant (testing overlapping code paths) or obsolete (testing removed functionality). Periodic triage — reviewing test value against maintenance cost — prevents unchecked suite growth from degrading pipeline duration without a corresponding increase in defect-detection power.

**Flaky test quarantine**: A regression test that fails intermittently without a corresponding code change undermines trust in the entire suite's signal. Standard practice is to quarantine (mark and exclude from blocking gates) a flaky test immediately upon detection, track its root cause, and restore it to the blocking suite only once fixed — never simply deleting it, since deletion silently removes verification coverage.

**Versioned baseline tracking**: For suites incorporating golden/snapshot comparisons (e.g., expected sensor output curves, expected rendered UI states), the baseline artifacts themselves require version control and deliberate review on update, since an uncritically "accepted" new baseline can mask an actual regression.

### Regression Testing in Robotics Contexts

Robotic systems introduce regression categories not typical of pure software systems:

- **Behavioral regression**: A control algorithm change causes previously acceptable trajectory, timing, or stability characteristics to degrade, even though no discrete "test assertion" in the traditional sense may have existed before — this motivates property-based or metamorphic regression tests (e.g., "output trajectory smoothness must not exceed threshold X" rather than an exact expected trajectory).
- **Simulation regression baselines**: Gazebo or other simulation-based system tests often compare against a tolerance band around expected behavior (e.g., final pose within $\epsilon$ of target) rather than exact equality, since simulated physics can introduce minor non-determinism across runs.
- **Hardware-in-the-Loop (HIL) regression subsets**: Due to physical resource constraints, HIL-based regression coverage is typically a curated, smaller subset of the full suite, prioritized by safety criticality, run on a reduced cadence relative to pure software/simulation regression tests.

### Example: Tagging Tests for Regression Suite Membership (pytest)

```python
import pytest

@pytest.mark.regression
@pytest.mark.requirement("REQ-042")
def test_battery_cutoff_at_low_voltage():
    """Regression test locking in fix for defect BUG-118:
    controller previously failed to cut power below 10.5V threshold."""
    controller = PowerController()
    controller.set_voltage(10.4)
    assert controller.power_enabled is False
```

```ini
# pytest.ini
[pytest]
markers =
    regression: tests maintained as part of the persistent regression suite
    requirement(id): tests traced to a specific requirement ID
```

```bash
# Run only the regression suite in a CI stage
pytest -m regression --junitxml=regression-results.xml
```

Tagging tests explicitly (rather than relying on directory location alone) allows the same physical test file to participate in both a fast "regression" gate and a broader "full suite" run, and enables direct traceability-matrix generation by cross-referencing the `requirement` marker against a requirements database.

### Metrics for Regression Suite Health

- **Defect escape rate**: Defects found post-release that regression testing should have caught — a rising rate signals coverage gaps requiring new defect-derived tests.
- **Suite execution duration trend**: Monitored to catch unchecked growth before it erodes CI feedback speed.
- **Flaky test count/rate**: Tracked per suite to protect gate trustworthiness.
- **Requirement traceability coverage**: Percentage of specified requirements with at least one mapped regression test, often required as formal evidence in regulated V&V domains (e.g., DO-178C, ISO 26262).

### Common Pitfalls

- Silently deleting failing regression tests instead of triaging whether the failure indicates a genuine regression or an obsolete test
- Allowing the suite to grow unbounded without pruning, degrading CI feedback speed over the project's lifetime
- Writing defect-derived tests that assert only on the exact reported symptom rather than the underlying root cause, allowing closely related regressions to slip through
- Treating exact-equality assertions as the default for inherently non-deterministic system behavior (simulation, real-time control), producing chronic false failures instead of appropriate tolerance-based assertions

### Related Topics

- Test Automation Frameworks and Strategy
- Continuous Integration and Continuous Testing Pipelines
- Requirements Traceability Matrix (RTM) Construction
- Flaky Test Detection and Quarantine Strategies
- Property-Based and Metamorphic Testing
- Defect Root Cause Analysis and FMEA
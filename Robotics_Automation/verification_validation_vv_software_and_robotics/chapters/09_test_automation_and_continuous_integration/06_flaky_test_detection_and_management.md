## Flaky Test Detection and Management

### Overview

A flaky test is an automated test that produces both passing and failing results across multiple executions against the same, unchanged code — its outcome is non-deterministic with respect to the code under test. Flakiness is distinct from a genuine regression (a failure caused by an actual code change) and from a consistently broken test (one that always fails); it specifically describes inconsistency. Within V&V, flaky tests are a serious integrity threat: they erode the evidentiary value of a passing test suite, since a "green" pipeline no longer reliably means "all verified behavior still holds" if some fraction of that green result is attributable to chance rather than correctness.

### Why Flakiness Matters for V&V

- **Erodes trust in gate signals**: If developers learn that certain tests fail intermittently regardless of code quality, the rational response is to re-run failed pipelines until green, which defeats the purpose of an automated quality gate.
- **Masks genuine regressions**: A real defect introduced alongside a known-flaky test's failure can be dismissed as "just flakiness" and merged unverified.
- **Wastes CI/CT resources**: Re-runs and investigation time for non-code-caused failures directly consume pipeline compute and developer time that would otherwise support new verification coverage.
- **Undermines traceability claims**: In regulated V&V contexts, a regression suite is often cited as evidence that specified requirements remain satisfied; a suite with known unmanaged flakiness weakens the credibility of that evidence.

### Common Root Causes of Flakiness

```mermaid
graph TD
    A[Flaky Test Root Causes] --> B[Timing / Async Issues]
    A --> C[Shared / Leaked State]
    A --> D[Environment Dependency]
    A --> E[Concurrency / Race Conditions]
    A --> F[Test Order Dependency]
    A --> G[External Resource Instability]
    B --> B1[Fixed sleep instead of polling]
    B --> B2[Race between assertion and async callback]
    C --> C1[Shared database not reset between tests]
    C --> C2[Global/static variables carrying state]
    D --> D1[Differing CI runner load/clock]
    D --> D2[Missing environment isolation]
    E --> E1[Multi-threaded code with nondeterministic ordering]
    F --> F1[Test B assumes state left by Test A]
    G --> G1[Flaky third-party API or network call]
```

1. **Timing and asynchronous execution issues**: The most common cause, especially in message-driven systems (ROS node graphs, event-driven services). A test asserts before an asynchronous operation has completed, or uses a fixed-duration sleep that is sometimes insufficient under CI load.
2. **Shared or leaked state**: Tests that do not fully reset shared resources (databases, filesystem, global variables, singleton instances) between runs can pass or fail depending on execution order or prior test side effects.
3. **Environment dependency**: Tests that implicitly depend on wall-clock time, locale, timezone, available system resources, or network conditions that vary between CI runs.
4. **Concurrency and race conditions**: Tests exercising multithreaded or multi-process code may expose genuine non-deterministic behavior in the SUT itself, not just in the test.
5. **Test order dependency**: A test that only passes when run after another specific test (due to shared fixtures or state), and fails when test execution order changes — common when parallelizing suites for speed.
6. **External resource instability**: Tests depending on real third-party APIs, network calls, or physical hardware in the loop, where the external resource's own reliability introduces test-result variance unrelated to the SUT.

### Detection Strategies

**Key Points**

- **Re-run-based detection**: The most direct method — automatically re-run a failed test (or the full suite) a fixed number of times; if it both passes and fails across runs with no code change, flag it as flaky. Many CI platforms support this as a built-in retry-and-report mechanism.
- **Statistical historical analysis**: Track pass/fail outcomes per test across pipeline runs over time; a test with a non-zero, non-100% pass rate against unchanged code is a strong flakiness signal, independent of any single run's outcome.
- **Repeated local execution**: Running a suspect test in a tight loop (e.g., hundreds of iterations) locally or in an isolated CI job can surface flakiness that occurs too rarely to catch from normal single-run pipeline execution.
- **Order randomization**: Deliberately randomizing test execution order across runs (many test runners support a `--random-order` or seed-based shuffle flag) surfaces order-dependency-caused flakiness that a fixed, always-identical order would never expose.
- **Parallel execution stress testing**: Running the suite under varying levels of parallelism/load can reveal shared-state or resource-contention flakiness that only manifests under concurrent execution.

### Example: Detecting Flakiness via Repeated Execution (pytest)

```bash
# Run a specific suspect test 200 times, stopping at first failure with verbose output
pytest test_filter_node.py::test_publishes_within_timeout \
    --count=200 -x -v
```

```bash
# Randomize test order using a fixed seed for reproducibility of the randomization itself
pytest --random-order --random-order-seed=12345
```

The `--count` flag (via `pytest-repeat`) and `--random-order` (via `pytest-random-order`) are common plugin-based mechanisms for surfacing timing- and order-dependent flakiness that a single, deterministically ordered run would not reveal.

### Management Strategies

**Quarantine, don't delete**: Upon confirming a test is flaky, the standard practice is to mark it and exclude it from *blocking* pipeline gates (so it no longer causes false-positive pipeline failures) while keeping it executing in a non-blocking, monitored capacity — never simply deleting it, since deletion silently removes whatever genuine verification coverage the test originally provided.

```python
import pytest

@pytest.mark.flaky_quarantine(reason="JIRA-4821: timing race in async callback, under investigation")
def test_publishes_within_timeout():
    ...
```

```ini
# pytest.ini
[pytest]
markers =
    flaky_quarantine: known-flaky test excluded from blocking gate, tracked for fix
```

```bash
# Blocking gate stage — excludes quarantined tests
pytest -m "not flaky_quarantine"

# Separate monitoring stage — still runs quarantined tests, non-blocking
pytest -m "flaky_quarantine" --continue-on-collection-errors || true
```

**Root-cause triage before re-enabling**: A quarantined test should not simply sit indefinitely — each quarantined test should be tracked (e.g., linked to an issue/ticket) with an owner responsible for identifying the root cause (timing, shared state, environment) and restoring it to the blocking suite once genuinely fixed, since an ever-growing quarantine list represents accumulating unverified risk.

**Fixing common root causes**:

- Replace fixed-duration sleeps with polling loops that wait for an explicit condition with a bounded timeout, rather than an arbitrary fixed delay.
- Ensure each test independently sets up and tears down its own state (fresh database transaction, isolated fixture scope) rather than relying on shared global state.
- Isolate tests from real network/external dependencies via mocks, stubs, or containerized fakes (e.g., Testcontainers) to remove external-resource instability as a variance source.
- Make concurrency-dependent tests explicitly deterministic where possible (e.g., using synchronization primitives to control interleaving in the test itself, rather than relying on incidental timing).

### Flakiness in Robotics and Simulation-Based Testing

Simulation and hardware-in-the-loop (HIL) contexts introduce flakiness sources beyond typical software systems:

- **Physics engine non-determinism**: Some simulators introduce small run-to-run variance in physics integration even with identical inputs, requiring tolerance-based rather than exact-equality oracles to avoid false flakiness classification.
- **Real-time scheduling variance**: On non-real-time operating systems, control loop timing can vary between runs under CI load, affecting tests asserting on timing-sensitive behavior.
- **HIL rig contention**: Shared physical hardware rigs used across multiple concurrent CI runs can introduce state leakage between runs if not fully reset, a physical analog of the shared-state software root cause.

[Inference] Because simulation-based tests inherently involve more sources of run-to-run variance than pure software unit tests, teams commonly apply looser flakiness-tolerance thresholds (e.g., requiring more repeated failures before quarantining) at the simulation/system level than at the unit level, though the appropriate threshold depends on the simulator's own determinism guarantees.

### Metrics for Flaky Test Management

- **Flaky test rate**: Proportion of the suite currently in quarantine or exhibiting inconsistent pass/fail history — a direct suite-health indicator.
- **Mean time to de-flake**: Average duration a test remains in quarantine before root cause is fixed and it returns to the blocking suite; a rising trend signals under-resourced triage.
- **False-failure rate**: Proportion of pipeline failures attributable to flakiness rather than genuine regressions, tracked to justify investment in de-flaking work.

### Common Pitfalls

- Responding to flaky failures by simply re-running the pipeline until green, without ever recording or triaging the flakiness
- Deleting a flaky test outright rather than quarantining and fixing it, silently losing its verification coverage
- Leaving quarantined tests unowned and untracked indefinitely, allowing unverified risk to accumulate invisibly
- Applying identical flakiness-tolerance thresholds across fundamentally different test types (deterministic unit tests vs. inherently variable simulation tests) without adjusting for their differing noise characteristics

### Related Topics

- Test Automation Frameworks and Strategy
- Continuous Integration and Continuous Testing Pipelines
- Automated Regression Suites
- Test Oracles and Result Verification
- ROS and ROS2 Testing Frameworks
- Hardware-in-the-Loop (HIL) Testing for Robotics
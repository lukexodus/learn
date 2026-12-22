## Test Analytics and Performance Regression Detection


### Overview and Motivation

Continuous integration produces a steady stream of evidence: thousands of test outcomes, timings, logs, coverage reports, and benchmark measurements per day. Without analysis, that evidence is a pile of pass/fail lights. Two related disciplines turn it into decisions:

- **Test analytics**: collecting, storing, and analyzing test-execution data (outcomes, durations, retries, environments, coverage, failure causes) to measure the health of the test suite and the build, find unreliable tests, cluster and triage failures, and speed up feedback.
- **Performance regression detection**: identifying, with appropriate statistical care, when a code change makes the system measurably slower, heavier, or less deterministic (higher latency, jitter, CPU, memory, energy, or binary size) compared with a baseline or a budget.

Robotic and automation software makes both harder and more important:

- **Real-time behavior**: a control loop that meets its deadline 99.99% of the time but misses it occasionally after a change can still destabilize a robot. Averages hide this; tail latency and jitter matter.
- **Nondeterminism**: simulation, scheduling, sensor noise, and middleware discovery make results vary run to run, producing flaky tests and noisy benchmarks.
- **Hardware dependence**: performance varies by CPU model, thermal state, frequency scaling, GPU, and operating-system configuration.
- **Long-running and stateful behavior**: memory leaks, battery drain, and drift appear only over hours.
- **Physical cost of mistakes**: regressions found in the field are far more expensive than regressions found in CI.

**Key Points**

- Treat test results and benchmark samples as **data**: store raw records with rich metadata (commit, environment, seed, hardware, configuration), not just pass/fail summaries.
- A **flaky test** is a test that gives different outcomes on the same code; it erodes trust in CI and must be detected, quarantined, and fixed systematically.
- Performance measurements are **random variables**. Detection needs repetition, controlled environments, effect-size thresholds, and statistics (confidence intervals, nonparametric tests, change-point detection).
- Use **layered detection**: cheap, low-noise checks on every pull request; thorough benchmarks on dedicated hardware after merge; hardware-in-the-loop gates before release.
- Beware **gradual drift**: many small regressions that each pass a per-commit threshold can add up to a large degradation. Compare against long-window baselines and absolute budgets.
- Automated **bisection** and ownership routing convert a detected regression into a fix quickly.

---

### Part 1: Test Analytics

#### Data Sources and Formats

| Source | Typical format | Notes |
| --- | --- | --- |
| pytest | JUnit XML via `--junitxml=report.xml` | Most CI systems can ingest it |
| GoogleTest (C++) | XML via `--gtest_output=xml:report.xml` | Includes per-test time and failures |
| CTest | JUnit via `ctest --output-junit report.xml` (recent CMake versions) | Verify availability in your CMake version |
| colcon (ROS 2) | Per-package test result files (XML) summarized by `colcon test-result` | Aggregates across packages |
| Simulation scenario runners | Custom JSON (scenario id, seed, outcome, metrics) | Define a schema early |
| Coverage tools | gcov/lcov/gcovr (C/C++), coverage.py (Python) | Line, branch, and diff coverage |
| CI platform | Job and step durations, queue time, runner identity | Needed for feedback-time analytics |
| Logs and artifacts | Text logs, rosbags, screenshots, traces | Link from records; do not inline |

#### A Minimal Data Model

Store **one row per test execution**, plus metadata that explains variance.

```sql
CREATE TABLE test_results (
    run_id        TEXT        NOT NULL,   -- CI job or pipeline run
    commit_sha    TEXT        NOT NULL,
    branch        TEXT,
    test_id       TEXT        NOT NULL,   -- stable identifier: suite::case
    outcome       TEXT        NOT NULL,   -- pass | fail | error | skip
    duration_s    DOUBLE PRECISION,
    attempt       INTEGER     DEFAULT 1,  -- retry counter
    seed          BIGINT,                 -- random seed, if any
    runner_id     TEXT,                   -- machine or container pool
    hardware      TEXT,                   -- cpu model, gpu, robot rig id
    env_hash      TEXT,                   -- hash of toolchain/OS/config
    failure_sig   TEXT,                   -- normalized failure signature
    artifact_url  TEXT,
    started_at    TIMESTAMPTZ NOT NULL
);
CREATE INDEX ON test_results (test_id, started_at);
CREATE INDEX ON test_results (commit_sha, test_id);
```

Columnar or time-series stores are common at scale; the logical schema matters more than the engine.

#### Core Metrics

| Metric | Definition | Use |
| --- | --- | --- |
| Pass rate | Passing executions divided by total non-skipped executions | Overall health; segment by branch (main vs. PR) |
| Flake rate | Fraction of tests (or executions) with inconsistent outcomes on identical code | Trust in CI |
| Time to feedback | Commit (or push) to final CI verdict, usually reported as p50 and p95 | Developer productivity |
| Test duration percentiles | p50, p95, p99 per test and per suite | Find slow tests; plan parallelism |
| Queue time | Time waiting for a runner | Capacity planning |
| Failure categories | Product bug, test bug, infrastructure, environment | Where to invest |
| Mean time to fix a broken main | Time from first red build on main to green | Discipline of the team |
| Coverage and diff coverage | Fraction of lines/branches exercised; coverage of changed lines | Test adequacy |
| Mutation score | Fraction of injected code mutants detected by tests | Test strength (expensive) |
| Escape rate | Defects found in later stages (HIL, field) that earlier tests should have caught | Evaluates test design |

#### Flaky Tests

A **flaky test** passes and fails nondeterministically without relevant code changes. Common robotics causes:

| Cause | Examples |
| --- | --- |
| Timing assumptions | `sleep(2)` instead of waiting for a condition; wall-clock timeouts on loaded CI runners |
| Middleware nondeterminism | DDS discovery latency, message ordering, dropped best-effort messages, QoS mismatches |
| Shared resources | Fixed ports, reused ROS domain IDs, shared files, GPU contention |
| Simulation nondeterminism | Unseeded randomness, physics solver differences, real-time factor below 1.0 |
| Hardware and environment | Sensor noise on a real rig, thermal throttling, USB enumeration order |
| Order dependence | Tests that rely on state left by earlier tests |
| Resource limits | Memory pressure, CPU starvation in shared containers |

**Why flakiness is costly.** If a suite has $N$ independent tests, each failing spuriously with probability $p_i$, the probability that a correct build passes is:

$$P(\text{pass}) = \prod_{i=1}^{N} (1 - p_i)$$

For $N = 1000$ tests each with $p = 0.001$ (a 0.1% flake rate):

$$P(\text{pass}) = 0.999^{1000} \approx 0.368$$

so roughly 63% of correct builds would fail spuriously. Even very small per-test flake rates become severe at scale.

**Detection approaches**

1. **Same-commit inconsistency**: a test that both passes and fails on the *same commit* (across retries or reruns) is flaky by definition, since the code did not change.
2. **History-based flip rate**: over an ordered history of runs on stable code, count transitions between pass and fail. A high transition count relative to run count indicates flakiness.
3. **Deliberate reruns**: rerun suspicious failures (and a sample of passes) multiple times on the same artifact, tracking each attempt.
4. **Stress and shuffle runs**: run tests repeatedly, in randomized order, in parallel, and under CPU or I/O load to expose timing and order dependence.
5. **Environment diffing**: compare failures by runner, hardware, and time of day to separate environmental from test-logic causes.

**Example: Analyzing JUnit Results for Flakiness and Duration**

Expected layout: `results/<commit_sha>/<run>.xml`, with multiple runs per commit where reruns occurred.

```python
import glob
import xml.etree.ElementTree as ET
from collections import defaultdict


def load_junit(path, commit):
    """Yield (test_id, commit, outcome, duration_s) for each testcase in a JUnit XML file."""
    root = ET.parse(path).getroot()
    for case in root.iter("testcase"):
        test_id = f'{case.get("classname", "")}::{case.get("name", "")}'
        if case.find("failure") is not None or case.find("error") is not None:
            outcome = "fail"
        elif case.find("skipped") is not None:
            outcome = "skip"
        else:
            outcome = "pass"
        yield test_id, commit, outcome, float(case.get("time", 0.0))


def analyze(results_glob):
    outcomes_by_test_commit = defaultdict(set)
    durations = defaultdict(list)
    totals = defaultdict(lambda: [0, 0])          # [runs, fails]

    for path in sorted(glob.glob(results_glob)):
        commit = path.split("/")[-2]
        for test_id, c, outcome, dur in load_junit(path, commit):
            if outcome == "skip":
                continue
            outcomes_by_test_commit[(test_id, c)].add(outcome)
            durations[test_id].append(dur)
            totals[test_id][0] += 1
            totals[test_id][1] += outcome == "fail"

    flaky_commits = defaultdict(int)
    for (test_id, _commit), outcomes in outcomes_by_test_commit.items():
        if outcomes == {"pass", "fail"}:           # same code, different outcome
            flaky_commits[test_id] += 1

    rows = []
    for test_id, (runs, fails) in totals.items():
        d = sorted(durations[test_id])
        p95 = d[min(len(d) - 1, int(0.95 * len(d)))]
        rows.append((test_id, runs, 100.0 * fails / runs, flaky_commits[test_id], p95))
    rows.sort(key=lambda r: (-r[3], -r[2]))
    return rows


if __name__ == "__main__":
    print(f'{"test_id":45} {"runs":>5} {"fail%":>6} {"flaky":>6} {"p95_s":>7}')
    for test_id, runs, fail_pct, flaky, p95 in analyze("results/*/*.xml")[:10]:
        print(f"{test_id:45} {runs:5d} {fail_pct:6.1f} {flaky:6d} {p95:7.2f}")
```

**Output** (illustrative)

```text
test_id                                        runs  fail%  flaky   p95_s
nav_tests.TestDocking::test_dock_timeout        240    6.7     14    4.82
perception_tests.TestSync::test_stamp_match     240    2.9      7    0.91
planner_tests.TestReplan::test_dynamic_block    240    0.8      2    1.37
```

Equivalent SQL for a data warehouse:

```sql
SELECT test_id, COUNT(*) AS flaky_commits
FROM (
    SELECT test_id, commit_sha
    FROM test_results
    WHERE started_at >= now() - interval '30 days'
      AND outcome IN ('pass', 'fail')
    GROUP BY test_id, commit_sha
    HAVING COUNT(DISTINCT outcome) > 1
) AS inconsistent
GROUP BY test_id
ORDER BY flaky_commits DESC
LIMIT 20;
```

**Flaky-test lifecycle and quarantine**

```mermaid
flowchart LR
    A["Detect: inconsistent outcome on same commit"] --> B["Quarantine: run but do not block"]
    B --> C["File ticket with owner and failure evidence"]
    C --> D["Diagnose: stress, seed, environment diffing"]
    D --> E["Fix test or product code"]
    E --> F["Verify: N consecutive clean runs"]
    F --> G["Reinstate as blocking"]
    B --> H{"Quarantine expired?"}
    H -->|"yes"| I["Escalate or delete test"]
    H -->|"no"| D
```

Quarantine policy essentials: a quarantined test **still runs and reports** (so the data keeps flowing) but does not block merges; each entry has an owner, a ticket, and an expiry date; the number of quarantined tests is a tracked metric; and tests covering safety-relevant behavior need a compensating check while quarantined.

```python
# conftest.py
def pytest_configure(config):
    config.addinivalue_line(
        "markers", "quarantine(reason): known-flaky test, non-blocking until fixed"
    )

# test_docking.py
import pytest

@pytest.mark.quarantine(reason="DDS discovery race, TICKET-123")
def test_dock_timeout():
    ...
```

```bash
pytest -m "not quarantine" --junitxml=blocking.xml      # gate: blocks merge
pytest -m "quarantine"     --junitxml=quarantine.xml || true   # reports only
```

**Reducing flakiness in robotics tests**

- Wait on **conditions** (a message received, a lifecycle state reached) with bounded timeouts, not fixed sleeps.
- Use **simulated time** and deterministic stepping where logic, not compute cost, is under test.
- **Seed** all random sources and record the seed in the result.
- **Isolate** parallel jobs: unique ROS domain IDs or network namespaces, ephemeral ports, temporary directories.
- Constrain and record **resources** (CPU limits, GPU assignment) for reproducibility.
- Make tests **order-independent** and hermetic; randomize order periodically to expose coupling.
- Prefer **recorded sensor data** (rosbag replay) over live sensors for regression tests.

#### Failure Triage and Clustering

At scale, one root cause can trigger hundreds of failing tests. Group failures by a **signature**: a normalized form of the error message and top stack frames, with volatile details (addresses, numbers, paths, identifiers) removed.

```python
import hashlib
import re

_NORMALIZERS = [
    (re.compile(r"[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}"), "UUID"),
    (re.compile(r"0x[0-9a-fA-F]+"), "0xADDR"),
    (re.compile(r"/tmp/[^\s:]+"), "/tmp/PATH"),
    (re.compile(r"\b\d+(\.\d+)?\b"), "N"),
]


def failure_signature(message: str, max_lines: int = 5) -> str:
    lines = [ln.strip() for ln in message.splitlines() if ln.strip()][:max_lines]
    norm = []
    for ln in lines:
        for pattern, repl in _NORMALIZERS:
            ln = pattern.sub(repl, ln)
        norm.append(ln)
    return hashlib.sha1("\n".join(norm).encode()).hexdigest()[:12]


a = "Timeout after 5.02 s waiting for /dock_status at 0x7f3a1c (run 8841)"
b = "Timeout after 5.31 s waiting for /dock_status at 0x7fa2b0 (run 8902)"
print(failure_signature(a) == failure_signature(b))
```

**Output**

```text
True
```

Signature-based grouping supports dashboards ("top 10 failure signatures this week"), automatic de-duplication of tickets, and comparing infrastructure failures (timeouts, out-of-memory, runner crashes) with product failures.

**Culprit identification**: when `main` breaks, automated bisection (`git bisect run`) over the commit range, or batching and splitting of pending changes, finds the offending commit. Bisection needs a **deterministic** failure check; for flaky or noisy checks, run each candidate multiple times and decide by majority or statistical test.

#### Test Selection and Impact Analysis

Running everything on every change does not scale. Strategies:

| Technique | Idea | Risk and mitigation |
| --- | --- | --- |
| Build-graph selection | Run tests only for packages affected by changed files and their dependents (for example, colcon's package-selection options such as `--packages-above` select dependents; verify flags for your version) | Misses runtime or data-driven coupling; run the full suite regularly |
| Coverage-based impact analysis | Map tests to code they exercise; select tests covering changed lines | Needs maintained coverage maps |
| Historical failure correlation | Prioritize tests that historically failed with similar changes | Heuristic; may miss novel failures |
| Predictive (learned) selection | Model estimates failure probability per test given the change | [Inference] Gains depend on data quality; monitor missed-failure rate |
| Fail-fast ordering | Run fast, high-signal, recently failed tests first | Reduces time to first signal |
| Sharding and parallelism | Distribute tests by historical duration for balanced shards | Requires duration analytics |

Always pair selection with a **safety net**: a full-suite run on `main` at a regular cadence and before releases, and a tracked metric of defects that selection would have missed.

#### Coverage Analytics

- Track **line, branch, and diff coverage** (coverage of lines touched by a change); gate on diff coverage rather than an overall percentage to avoid perverse incentives.
- Interpret coverage as a **negative signal**: low coverage indicates untested code, but high coverage does not prove tests are meaningful. **Mutation testing** estimates test strength by checking whether injected faults are detected.
- For safety-relevant code, structural coverage criteria (statement, branch, MC/DC for the highest integrity levels in some standards) may be mandated; consult the applicable standard.
- Exclude generated code and third-party code from targets to keep numbers meaningful.

---

### Part 2: Performance Regression Detection

#### What to Measure

| Category | Metrics (robotics examples) |
| --- | --- |
| Latency | Sensor-to-actuation delay, callback execution time, planner solve time, perception inference time, message transport latency |
| Real-time determinism | Control-loop period, jitter (deviation from nominal period), deadline-miss rate, worst observed execution time |
| Throughput | Frames per second, point-cloud rate, planning queries per second, messages per second |
| Resource use | CPU time per node, peak and steady-state memory (RSS), allocations, GPU memory, thread count |
| Memory behavior | Growth slope over long runs (leak detection), fragmentation |
| Startup and recovery | Boot time, node launch time, time to recover after a fault |
| Energy | Energy per mission or per meter traveled, battery drain rate |
| Size | Binary size, container image size, firmware size relative to flash capacity |
| Quality under load | Localization error, tracking accuracy, mission success rate (treated as performance-like regressions) |

Distinguish **deterministic metrics** (instruction counts, allocation counts, binary size), which are reproducible and cheap to gate, from **timing metrics** (wall-clock latency), which are noisy and need statistics.

#### Sources of Measurement Noise

| Source | Mitigation |
| --- | --- |
| Shared CI runners, noisy neighbors | Dedicated benchmark hardware; one job at a time |
| CPU frequency scaling and turbo | Fix the governor (for example `performance`) and document frequency settings |
| Thermal throttling | Warm up; cool-down between runs; monitor temperature; discard throttled runs |
| Scheduler interference | Pin benchmarks to isolated cores (`taskset`, `isolcpus`), real-time priority, quiet background services |
| Cache and memory state | Warm-up iterations; consistent memory layout; randomized benchmark order |
| ASLR, allocator behavior | Repeat across multiple process launches; accept as variance or fix configuration |
| JIT and garbage collection (managed languages) | Warm-up; report GC-inclusive metrics |
| Network and I/O | Loopback or isolated network; local disks |
| Simulation nondeterminism | Fixed seeds; deterministic stepping; measure compute cost separately from sim logic |
| Different machines between baseline and candidate | Run baseline and candidate on the **same machine**, interleaved |

```bash
# Example benchmark-rig preparation (Linux; exact commands vary by distribution and hardware)
sudo cpupower frequency-set -g performance
taskset -c 2 ./planner_bench --benchmark_repetitions=20

# Deterministic counters are far less noisy than time
perf stat -e instructions,cycles,cache-misses -- ./planner_bench

# Baseline OS scheduling latency on the rig (requires rt-tests)
sudo cyclictest -m -p 90 -t 1 -a 2 -i 1000 -l 100000
```

For real-time targets, a **PREEMPT_RT** kernel and measured scheduling latency (for example with `cyclictest`) establish the platform's own jitter floor, which bounds what application-level benchmarks can resolve.

#### Benchmark Types and Tools

| Type | Scope | Tools (examples) |
| --- | --- | --- |
| Microbenchmark | A function or algorithm | Google Benchmark (C++), pytest-benchmark (Python), Criterion (Rust) |
| Component benchmark | A node or library with realistic inputs (recorded data) | Custom harness with rosbag replay |
| Scenario / macro benchmark | Whole stack in simulation on a defined mission | Simulator with fixed seed and scenario set |
| Tracing-based measurement | End-to-end latency from instrumentation | `ros2_tracing` (LTTng-based), eBPF tools, perf |
| HIL / rig benchmark | Real controllers and drivers, simulated plant | HIL benches with fixed configuration |
| Long-duration soak test | Hours of operation | Resource monitors, regression on memory slope |

C++ microbenchmark with Google Benchmark:

```cpp
#include <benchmark/benchmark.h>
#include "planner/planner.hpp"      // hypothetical project header

static void BM_PlanPath(benchmark::State& state) {
  Planner planner(load_map("warehouse.yaml"));
  for (auto _ : state) {
    auto path = planner.plan({0.0, 0.0}, {50.0, 40.0});
    benchmark::DoNotOptimize(path);   // prevent the compiler from removing the work
  }
}
BENCHMARK(BM_PlanPath)->Unit(benchmark::kMillisecond)->UseRealTime();

BENCHMARK_MAIN();
```

```bash
./planner_bench --benchmark_repetitions=20 \
                --benchmark_report_aggregates_only=true \
                --benchmark_out=candidate.json --benchmark_out_format=json

# Google Benchmark ships a comparison script that applies a nonparametric test
python3 tools/compare.py benchmarks baseline.json candidate.json
```

Option names and the comparison tool's location can vary by version; consult the project documentation.

#### Statistical Foundations

**Variability and noise level.** The coefficient of variation summarizes relative noise:

$$CV = \frac{\sigma}{\mu}$$

**Minimum detectable effect.** For comparing the means of two groups with $n$ samples each, common standard deviation $\sigma$, two-sided significance $\alpha$, and power $1-\beta$, the smallest true difference reliably detected is approximately:

$$\text{MDE} \approx \left(z_{1-\alpha/2} + z_{1-\beta}\right)\,\sigma\,\sqrt{\frac{2}{n}}$$

Example: with $CV = 3\%$, $\alpha = 0.05$ ($z = 1.96$), power 0.8 ($z = 0.8416$):

- $n = 10$: $\text{MDE} \approx 2.80 \times 0.03 \times 0.447 \approx 3.8\%$ of the mean.
- $n = 40$: $\text{MDE} \approx 2.80 \times 0.03 \times 0.224 \approx 1.9\%$ of the mean.

Quadrupling the sample count only halves the detectable effect, so reducing **noise** (better environment control) is usually more efficient than adding samples.

**Welch's t-test** compares means without assuming equal variances:

$$t = \frac{\bar{x}_1 - \bar{x}_2}{\sqrt{\dfrac{s_1^2}{n_1} + \dfrac{s_2^2}{n_2}}}$$

**Mann-Whitney U test** is a nonparametric alternative that compares distributions through ranks. It is robust to skew and outliers, which are typical of latency data. Performance distributions are often multimodal or heavy-tailed, so normality assumptions deserve scrutiny.

**Bootstrap confidence intervals** resample the observed data to estimate the uncertainty of *any* statistic, such as the ratio of medians or of p99 values, without distributional assumptions.

**Statistical versus practical significance.** With enough samples, tiny differences become statistically significant. Decisions should require *both* (a) the confidence interval excludes "no change" and (b) the effect exceeds a **minimum practical threshold** $\delta$ chosen from the system's requirements (for example 3% for latency).

**Tail metrics need large samples.** Estimating the 99th percentile requires at least several hundred observations, and the 99.9th percentile thousands. A single maximum is unstable (it tends to grow with sample size). For hard real-time requirements, measurement alone cannot prove a worst-case bound; static worst-case execution time analysis or conservative margins complement measurement.

**Multiple comparisons.** With hundreds of benchmarks, some will appear significant by chance. Reduce false alarms by requiring consistency (effect reproduced in repeated runs or consecutive commits), using per-benchmark thresholds derived from historical variance, and applying false-discovery-rate control (for example the Benjamini-Hochberg procedure) when testing many metrics simultaneously.

#### Detection Methods

| Method | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| Fixed threshold / budget | Fail if metric exceeds an absolute limit (for example p99 loop period over 1.1 ms) | Simple, tied to requirements | Does not detect regressions that stay below the limit |
| Percentage vs. baseline | Fail if slower than baseline by more than $x\%$ | Easy to explain | Sensitive to noise; ignores variance |
| Two-sample statistical test | Compare candidate samples with baseline samples (Welch, Mann-Whitney, bootstrap) | Accounts for noise | Needs repeated measurements for both |
| Control charts (EWMA, CUSUM) | Monitor a time series for sustained shifts | Detects small persistent shifts | Needs a stable reference period and tuning |
| Change-point detection | Locate points where the distribution of a series changes (for example E-divisive means, PELT) | Finds *when* a shift occurred; handles drift over many commits | More complex; needs enough history |
| Bisection | Binary search over commits using a pass/fail performance check | Finds the culprit commit | Needs reliable per-commit check |

Change-point detection for software performance data has been used in production at scale (for example, MongoDB published work on applying E-divisive means with permutation testing to CI performance data) [verify details against the original publication].

**CUSUM** (cumulative sum) accumulates deviations above a target and alarms when the sum exceeds a threshold. For an upward shift with target $\mu_0$, allowance $k$ (typically half the shift size to detect), and decision threshold $h$:

$$S_t = \max\left(0,\; S_{t-1} + (x_t - \mu_0 - k)\right), \qquad \text{alarm if } S_t > h$$

**EWMA** (exponentially weighted moving average) smooths a series with weight $\lambda \in (0,1]$:

$$z_t = \lambda x_t + (1-\lambda)\, z_{t-1}$$

and alarms when $z_t$ leaves control limits derived from baseline variability.

#### Example: Bootstrap Comparison of Two Benchmark Runs

```python
import numpy as np


def bootstrap_ratio_ci(base, cand, stat=np.median, n_boot=10_000, alpha=0.05, seed=0):
    """Return (point_ratio, lo, hi): ratio of `stat` (candidate / baseline)
    with a percentile bootstrap confidence interval."""
    rng = np.random.default_rng(seed)
    base, cand = np.asarray(base, float), np.asarray(cand, float)
    ratios = np.empty(n_boot)
    for i in range(n_boot):
        b = rng.choice(base, size=base.size, replace=True)
        c = rng.choice(cand, size=cand.size, replace=True)
        ratios[i] = stat(c) / stat(b)
    lo, hi = np.quantile(ratios, [alpha / 2, 1 - alpha / 2])
    return stat(cand) / stat(base), lo, hi


def verdict(ratio, lo, hi, delta=0.03):
    """Lower-is-better metric (latency). `delta` = minimum practical effect."""
    if lo > 1.0 and ratio >= 1 + delta:
        return "regression"
    if hi < 1.0 and ratio <= 1 - delta:
        return "improvement"
    if lo > 1.0:
        return "small_slowdown_track_trend"
    return "no_significant_change"


rng = np.random.default_rng(1)
baseline = rng.normal(1.00, 0.03, 30)     # ms, planner solve time
candidate = rng.normal(1.08, 0.03, 30)    # synthetic 8% slowdown
r, lo, hi = bootstrap_ratio_ci(baseline, candidate)
print(f"ratio={r:.3f}, 95% CI [{lo:.3f}, {hi:.3f}] -> {verdict(r, lo, hi)}")
```

**Output** (illustrative; exact values depend on the random draws)

```text
ratio=1.080, 95% CI [1.062, 1.098] -> regression
```

#### Example: CUSUM on a Nightly Series

```python
def cusum_first_alarm(series, target, k, h):
    """Return (alarm_index, estimated_onset_index) for the first upward shift, or (None, None)."""
    s, onset = 0.0, 0
    for i, x in enumerate(series):
        if s == 0.0:
            onset = i                       # last time the statistic was at zero
        s = max(0.0, s + (x - target - k))
        if s > h:
            return i, onset
    return None, None


# nightly p95 planner latency (ms); baseline period mean 10.0 ms, sigma about 0.2 ms
series = [10.1, 9.9, 10.0, 10.2, 9.8, 10.0, 10.6, 10.7, 10.5, 10.8, 10.6]
print(cusum_first_alarm(series, target=10.0, k=0.1, h=0.8))
```

**Output**

```text
(7, 6)
```

The alarm fires at index 7 with an estimated shift onset at index 6, two data points after the shift began. Detecting small shifts early trades off against false alarms through the choice of $k$ and $h$; calibrate them on historical data with known behavior.

#### Example: Control-Loop Timing Statistics

Collect per-cycle timestamps (for example via `ros2_tracing`, or a hardware timer) and compute distribution and deadline metrics:

```python
import numpy as np


def loop_stats(periods_us, nominal_us, miss_factor=1.5):
    p = np.asarray(periods_us, float)
    return {
        "n": int(p.size),
        "mean_us": float(p.mean()),
        "p50_us": float(np.percentile(p, 50)),
        "p99_us": float(np.percentile(p, 99)),
        "p999_us": float(np.percentile(p, 99.9)),
        "max_us": float(p.max()),
        "jitter_rms_us": float(np.sqrt(np.mean((p - nominal_us) ** 2))),
        "deadline_miss_rate": float(np.mean(p > miss_factor * nominal_us)),
    }
```

Compare these *distributions* (p99, p99.9, miss rate) between baseline and candidate, not only the mean; a change can leave the mean unchanged while worsening the tail.

#### Example: Memory-Leak Slope Test

```python
import numpy as np
from scipy import stats


def memory_growth(t_s, rss_mb, max_slope_mb_per_hour=1.0):
    """Linear regression of RSS over time; flag if the slope's 95% CI exceeds the budget."""
    res = stats.linregress(np.asarray(t_s, float), np.asarray(rss_mb, float))
    slope_h = res.slope * 3600.0
    ci_low_h = (res.slope - 1.96 * res.stderr) * 3600.0
    return slope_h, ci_low_h, ci_low_h > max_slope_mb_per_hour
```

If even the lower bound of the slope's confidence interval exceeds the budget, growth is both statistically and practically significant. Allocator caching and warm-up produce initial growth, so fit only the steady-state portion of a soak test.

#### Example: Automated Culprit Search with git bisect

```bash
#!/usr/bin/env bash
# ci/perf_check.sh -- exit 0 = good, 1 = bad, 125 = skip (cannot evaluate this commit)
cmake --build build --target planner_bench -j || exit 125
./build/planner_bench --benchmark_repetitions=15 \
    --benchmark_format=json > current.json || exit 125
python3 ci/compare_to_budget.py current.json \
    --metric BM_PlanPath_median --max-ms 12.0     # exits 0 within budget, 1 otherwise
```

```bash
git bisect start <bad_commit> <good_commit>
git bisect run ./ci/perf_check.sh
git bisect reset
```

`compare_to_budget.py` is a project-specific script. On noisy metrics, re-run borderline commits and prefer a deterministic proxy (instruction count) where it correlates with the regression, otherwise bisection can converge on the wrong commit.

---

### Part 3: Pipeline Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 230" role="img" aria-label="Performance regression detection pipeline">
<title>Performance Regression Detection Pipeline (svg_diagram)</title>
<rect x="0" y="0" width="900" height="230" fill="#ffffff" />
<text x="450" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Performance Regression Detection Pipeline (svg_diagram)</text>
<rect x="15" y="60" width="120" height="70" rx="8" fill="#eef2f7" stroke="#333333" />
<text x="75" y="88" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Run</text>
<text x="75" y="108" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">benchmarks, tests</text>
<rect x="165" y="60" width="120" height="70" rx="8" fill="#e3f2fd" stroke="#333333" />
<text x="225" y="88" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Collect</text>
<text x="225" y="108" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">normalize, tag metadata</text>
<rect x="315" y="60" width="120" height="70" rx="8" fill="#e8f5e9" stroke="#333333" />
<text x="375" y="88" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Store</text>
<text x="375" y="108" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">raw samples, history</text>
<rect x="465" y="60" width="120" height="70" rx="8" fill="#fff9c4" stroke="#333333" />
<text x="525" y="88" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Analyze</text>
<text x="525" y="108" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">compare, change-point</text>
<rect x="615" y="60" width="120" height="70" rx="8" fill="#f3e5f5" stroke="#333333" />
<text x="675" y="88" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Decide</text>
<text x="675" y="108" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">gate, warn, alert</text>
<rect x="765" y="60" width="120" height="70" rx="8" fill="#fdf1e3" stroke="#333333" />
<text x="825" y="88" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Triage</text>
<text x="825" y="108" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">bisect, owner, ticket</text>
<line x1="135" y1="95" x2="163" y2="95" stroke="#333333" stroke-width="2" marker-end="url(#parr)" />
<line x1="285" y1="95" x2="313" y2="95" stroke="#333333" stroke-width="2" marker-end="url(#parr)" />
<line x1="435" y1="95" x2="463" y2="95" stroke="#333333" stroke-width="2" marker-end="url(#parr)" />
<line x1="585" y1="95" x2="613" y2="95" stroke="#333333" stroke-width="2" marker-end="url(#parr)" />
<line x1="735" y1="95" x2="763" y2="95" stroke="#333333" stroke-width="2" marker-end="url(#parr)" />
<path d="M 825 132 L 825 185 L 75 185 L 75 134" fill="none" stroke="#333333" stroke-width="2" stroke-dasharray="6 4" marker-end="url(#parr)" />
<text x="450" y="205" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">feedback: fixes, updated budgets, improved benchmarks</text>
</svg>

#### Layered Detection Strategy

| Tier | Trigger | Environment | Checks | Action on failure |
| --- | --- | --- | --- | --- |
| PR gate | Every pull request | Shared CI, fast | Deterministic metrics (instruction counts, allocations, binary size), small benchmarks with generous thresholds | Block for large deterministic regressions; warn for timing |
| Post-merge | Each merge to `main` | Dedicated benchmark hardware | Repeated benchmarks, statistical comparison against baseline | Alert owner; open ticket; optional auto-revert |
| Nightly | Scheduled | Dedicated rig plus simulation scenarios | Full benchmark suite, scenario metrics, change-point detection over history | Alert; bisect to culprit |
| Soak | Weekly or pre-release | Long-run rig | Memory slope, thermal, battery drain | Block release if budgets exceeded |
| Release gate | Release candidate | HIL / physical rig | Real-time jitter, end-to-end latency, resource budgets | Block release |

#### Decision Flow for a Comparison

```mermaid
flowchart TD
    A["New benchmark samples"] --> B{"Enough repetitions and stable environment?"}
    B -->|"no"| C["Re-run or mark inconclusive"]
    B -->|"yes"| D["Compare with baseline: confidence interval of ratio"]
    D --> E{"CI lower bound above 1.0?"}
    E -->|"no"| F["No significant change"]
    E -->|"yes"| G{"Effect above minimum practical threshold?"}
    G -->|"no"| H["Track as small drift in trend"]
    G -->|"yes"| I{"Exceeds hard budget or requirement?"}
    I -->|"yes"| J["Block merge or release"]
    I -->|"no"| K["Warn, open ticket, notify owner"]
```

#### Baselines and Budgets

- **Rolling baseline**: compare against the last N stable runs on `main`. Adapts to legitimate changes but can hide **slow drift**: a 1% slowdown per commit passes every comparison while the system degrades substantially over a hundred commits.
- **Fixed release baseline**: compare against the last released version; catches cumulative drift but accumulates unrelated accepted changes.
- **Absolute budgets**: requirement-derived limits (for example control-loop p99.9 below a stated bound, memory below a stated ceiling). These are the ultimate acceptance criteria.
- Use **both** relative comparison (for early signal) and absolute budgets plus long-window trend monitoring (for drift).
- Version-control **budgets and thresholds** and review changes to them like code; a raised threshold needs justification.
- Record **intended regressions** (for example, a more accurate but slower algorithm) explicitly with an approval and an updated baseline, so the tooling stays trustworthy.

#### Stored Benchmark Record

```sql
CREATE TABLE benchmark_samples (
    benchmark_id  TEXT NOT NULL,        -- e.g. planner.BM_PlanPath
    metric        TEXT NOT NULL,        -- e.g. wall_time_ms, instructions
    value         DOUBLE PRECISION NOT NULL,
    unit          TEXT,
    commit_sha    TEXT NOT NULL,
    run_id        TEXT NOT NULL,
    repetition    INTEGER,
    machine_id    TEXT NOT NULL,
    cpu_model     TEXT,
    kernel        TEXT,
    governor      TEXT,
    compiler      TEXT,
    build_flags   TEXT,
    config_hash   TEXT,
    started_at    TIMESTAMPTZ NOT NULL
);
```

Store **raw samples**, not only means, so new statistics can be computed retroactively. Record environment metadata, because a kernel upgrade or a changed governor can masquerade as a code regression; detection tools should flag shifts coinciding with environment changes.

#### Example: Policy as Configuration

```yaml
performance_gates:
  pr:
    - metric: planner.instructions
      kind: deterministic
      max_regression_pct: 1.0
      action: block
    - metric: binary_size_bytes
      kind: deterministic
      max_regression_pct: 2.0
      action: block
    - metric: planner.wall_time_ms
      kind: timing
      repetitions: 15
      max_regression_pct: 10
      action: warn
  nightly:
    detector: change_point
    window_commits: 60
    min_effect_pct: 3
    metrics:
      - planner.wall_time_ms.p50
      - control_loop.period_us.p999
      - control_loop.deadline_miss_rate
      - nav_stack.rss_mb.slope_per_hour
    action: alert_owner_and_bisect
  release:
    budgets:
      control_loop.period_us.p999: { max: 1100 }
      control_loop.deadline_miss_rate: { max: 0.0001 }
      nav_stack.rss_mb.slope_per_hour: { max: 1.0 }
    action: block_release
```

Values are illustrative; real budgets derive from system requirements.

#### Example: Nightly Benchmark Workflow

```yaml
name: nightly-perf
on:
  schedule:
    - cron: "0 2 * * *"
jobs:
  bench:
    runs-on: [self-hosted, bench-rig]     # dedicated, isolated hardware
    steps:
      - uses: actions/checkout@v4
      - name: Prepare rig (governor, core isolation, warm-up)
        run: ./ci/prepare_rig.sh
      - name: Run benchmark suite
        run: ./ci/run_benchmarks.sh --out results.json
      - name: Ingest results with environment metadata
        run: python3 ci/ingest.py results.json --commit "$GITHUB_SHA"
      - name: Detect change points over recent history
        run: python3 ci/detect_changes.py --window 60 --alert
```

Scripts are project-specific; pin third-party actions by commit hash and consult your CI platform's documentation for syntax details.

---

### Reporting, Ownership, and Workflow

- **Pull-request feedback**: a concise summary (which metrics changed, by how much, with confidence intervals and links to raw data) posted as a comment or status check. Avoid walls of numbers; highlight only significant or budget-relevant changes.
- **Dashboards**: trend lines with change-point annotations, per-commit markers, and environment-change markers; test health boards (flake rate, time to feedback, quarantine count).
- **Ownership routing**: map tests and benchmarks to owning teams (for example via CODEOWNERS-style files) so alerts reach people who can act.
- **Triage workflow**: acknowledge, reproduce on the benchmark rig, bisect, decide (fix, revert, accept with updated baseline), document.
- **Alert quality**: track false-positive rate and time to resolution of alerts; too many false alarms train people to ignore them.
- **Regression ticket contents**: affected metric and benchmark, effect size with interval, first-bad and last-good commits, environment, links to traces and raw data, and suspected cause.

---

### Pitfalls and Best Practices

**Pitfalls**

- **Single-run comparisons**: judging a regression from one measurement per side.
- **Comparing across machines or environments**: baseline and candidate measured on different hardware or at different thermal states.
- **Averages only**: missing tail-latency, jitter, and deadline-miss changes.
- **Ignoring variance**: fixed percentage thresholds that either alarm constantly on noisy benchmarks or miss real regressions on quiet ones.
- **Gate on wall-clock time in shared CI**: noise leads to flaky performance gates and eventual disabling.
- **Boiling-frog drift**: only per-commit comparisons with a rolling baseline.
- **Retrying until green**: auto-retry hides flakiness unless every attempt is recorded and analyzed.
- **Quarantine without expiry**: quarantined tests become permanently ignored coverage.
- **Averaging away rare failures**: low-frequency failures in safety-relevant paths need targeted analysis, not just aggregate pass rate.
- **Optimizing the benchmark**: microbenchmarks that no longer represent real workload give misleading confidence; validate with scenario and rig measurements.
- **Unrecorded environment changes**: OS, compiler, or driver updates that shift results with no code change.
- **Simulation real-time factor ignored**: comparing wall-clock durations of simulated runs without accounting for simulator speed.

**Best Practices**

- Record **raw data with metadata** (commit, seed, hardware, environment hash) for every test and benchmark execution.
- Make test failures **reproducible**: seed, record, and replay (rosbag, deterministic simulation).
- Detect flakiness **systematically** (same-commit inconsistency, reruns, stress runs), quarantine with owners and expiry, and measure the flake rate as a first-class CI health metric.
- Use **deterministic proxies** (instruction counts, allocations, size) for fast PR gating and **statistical timing analysis** on dedicated hardware for the rest.
- Control the environment: dedicated rigs, fixed frequency governors, core isolation, warm-up, interleaved baseline and candidate runs.
- Gate on **effect size plus confidence**, not on significance alone, and keep thresholds and budgets in version control.
- Monitor **tails and determinism** (p99, p99.9, deadline misses, jitter) for real-time components.
- Combine **relative comparison, absolute budgets, and long-window trend/change-point monitoring**.
- Automate **bisection** and ownership routing, and review alert quality regularly.
- Feed findings back: every escaped regression becomes a new benchmark, test, or tighter budget.

---

**Conclusion**

Test analytics and performance regression detection convert the raw output of CI into actionable knowledge: which tests can be trusted, where feedback is slow, which failures share a root cause, and whether a change made the system slower, heavier, or less deterministic. For robotic and automation systems, success depends on capturing rich metadata, controlling measurement environments, analyzing distributions and tails rather than averages, using statistics that respect noise (confidence intervals, nonparametric tests, change-point detection), and enforcing requirement-derived budgets with layered gates from pull request through hardware-in-the-loop release.

**Related Topics**

- Flaky test management and quarantine policies
- Test impact analysis and predictive test selection
- Mutation testing and structural coverage (statement, branch, MC/DC)
- Benchmarking methodology: Google Benchmark, pytest-benchmark, rosbag replay
- Real-time performance analysis: `cyclictest`, PREEMPT_RT, `ros2_tracing`, worst-case execution time
- Statistical process control: CUSUM, EWMA, change-point detection (E-divisive, PELT)
- Bootstrap methods and nonparametric hypothesis tests
- Automated bisection and culprit finding
- Simulation determinism and real-time factor
- Observability: tracing, metrics, and logging for robot fleets
- CI health metrics and developer-productivity analytics
- Performance budgets and requirement-driven acceptance criteria
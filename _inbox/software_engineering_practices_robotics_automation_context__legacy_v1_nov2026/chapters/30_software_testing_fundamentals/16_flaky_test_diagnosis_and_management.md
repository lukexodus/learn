## Flaky Test Diagnosis and Management


### Overview

A **flaky test** is an automated test that produces different outcomes (pass or fail) across repeated runs of the same code, the same test, and nominally the same environment. Flakiness erodes trust in the test suite: engineers learn to ignore red builds, real regressions get masked, and CI throughput drops because of reruns and manual triage.

In robotics and automation, flakiness is amplified by factors that ordinary application code rarely faces: physical sensors with noise, actuators with mechanical latency, asynchronous middleware (for example, publish/subscribe message passing), real-time scheduling jitter, simulation nondeterminism, shared lab hardware, and wall-clock-dependent control loops.

**Key Points**

- Flakiness is a **nondeterminism** problem. The goal is to find and remove the source of nondeterminism, not to mask it with reruns.
- Diagnosis is empirical: reproduce at scale, capture evidence, bisect the cause, then fix.
- Management is a lifecycle: detect, quarantine, triage, fix, and reinstate, supported by metrics.
- Retries are a **mitigation** that reduces pipeline noise while a root-cause fix is pending. They are not a fix.
- Some failures that look flaky are real, rare bugs (race conditions, resource leaks, timing-dependent safety logic). Treat them as potential product defects first.

### Terminology

| Term | Definition |
| --- | --- |
| **Flaky test** | Same code, same test, different outcomes across runs |
| **Deterministic failure** | Fails every run for the same code; not flaky |
| **Intermittent failure** | Often used interchangeably with flaky; may also refer to a product bug that manifests rarely |
| **Flake rate** | Fraction of runs of a test (on unchanged code) that fail: $\text{flake rate} = \frac{\text{failed runs}}{\text{total runs}}$ |
| **Quarantine** | Moving a known-flaky test out of the blocking gate while it still runs and reports |
| **Rerun / retry** | Automatically re-executing a failed test, with the outcome interpreted by policy |
| **Test pollution** | A test leaves state behind that changes the outcome of later tests |

### Why Flakiness Matters: A Quantitative View

Suppose a suite has $n$ independent tests and each test $i$ has a flake rate $p_i$ on unchanged code. The probability that a run of the entire suite is green on a correct build is:

$$P(\text{green}) = \prod_{i=1}^{n} (1 - p_i)$$

For a uniform flake rate $p$, this becomes $(1-p)^n$. With $n = 1000$ tests and $p = 0.001$ (0.1% each):

$$P(\text{green}) = 0.999^{1000} \approx 0.368$$

So roughly 63% of builds of correct code would fail because of flakes alone. This is why a small per-test flake rate is unacceptable at suite scale.

#### Detecting a Flake Rate With Confidence

If a test has true flake rate $p$ and you run it $N$ times, the probability of observing **at least one** failure is:

$$P(\text{detect}) = 1 - (1-p)^N$$

To detect a flake of rate $p$ with confidence $c$, the required number of runs is:

$$N \ge \frac{\ln(1-c)}{\ln(1-p)}$$

For $p = 0.01$ and $c = 0.95$, this gives $N \ge \ln(0.05)/\ln(0.99) \approx 298$ runs. Low-rate flakes therefore need many repeated runs to reproduce, which is why stress and repeat tooling matters.

**Note:** these formulas assume independent runs with a constant failure probability. Real flakes often correlate with machine load, time of day, or hardware state, so treat the numbers as estimates [Inference].

### Root-Cause Taxonomy

Most flakes fall into a small number of categories. Classifying a flake guides both the diagnosis and the fix.

| Category | Mechanism | Robotics and Automation Example |
| --- | --- | --- |
| **Timing and async** | Fixed sleeps, race between producer and consumer, timeouts too tight | Test publishes a command and asserts on the response after `sleep(0.1)`; on a loaded CI machine the node is not yet ready |
| **Concurrency** | Data races, deadlocks, lock-ordering, non-atomic access | Control thread and telemetry thread share a pose estimate without synchronization |
| **Test-order dependency / pollution** | Shared global, singleton, file, or DB state | One test leaves a motor driver in a fault state; the next test inherits it |
| **Resource contention** | Port, file, GPU, or hardware already in use; parallel runs collide | Two CI jobs open the same serial port or the same fixed network port |
| **Environment** | Differences in OS, locale, timezone, CPU count, memory, library version | Test passes on a developer laptop but fails on a slow ARM CI runner |
| **Nondeterministic inputs** | Unseeded randomness, wall-clock time, hash ordering, unordered containers | Simulated sensor noise with an unseeded RNG pushes a value across a threshold |
| **Floating-point** | Exact equality, accumulation order, different instruction sets (FMA) | Pose compared with `==` after many accumulated transforms |
| **External dependency** | Network, cloud service, package registry, license server | A test downloads a map or model from a remote server |
| **Hardware and physical** | Sensor noise, thermal drift, mechanical backlash, battery level, connector wear | HIL test expects a servo to settle in 200 ms, but the rig's supply voltage sags |
| **Simulation nondeterminism** | Physics engine step-size variance, multithreaded solver ordering, real-time factor below 1 | Gazebo-style simulation running slower than real time causes missed deadlines |
| **Resource leaks** | Unclosed handles, memory growth, zombie processes | Previous test's node process still holds a topic or port |
| **Test-code defects** | Incorrect assumptions, over-specified assertions, weak synchronization | Asserting on the exact order of unordered messages |

```mermaid
flowchart TD
    A[Test fails intermittently] --> B{Fails on rerun with same commit?}
    B -->|Always fails| C[Deterministic failure: debug as normal bug]
    B -->|Sometimes passes| D{Fails when run alone?}
    D -->|Passes alone, fails in suite| E[Order dependency or pollution]
    D -->|Fails alone too| F{Fails under CPU stress or fewer cores?}
    F -->|Yes| G[Timing or concurrency race]
    F -->|No| H{Fails only on specific machine or rig?}
    H -->|Yes| I[Environment or hardware difference]
    H -->|No| J{Inputs seeded and clock injected?}
    J -->|No| K[Nondeterministic inputs: seed RNG, inject clock]
    J -->|Yes| L[External dependency, floating point, or genuine rare bug]
```

### Diagnosis Workflow

#### Step 1: Confirm and Quantify

1. **Identify the failing test and the exact commit.** Verify that the code under test did not change between a pass and a fail.
2. **Repeat the test many times** on the same commit to estimate the flake rate.
3. **Record the environment** for each run: machine ID, OS, compiler/interpreter version, CPU count, load, seed, and test ordering.

#### Step 2: Reproduce Reliably

Increase the chance of failure by amplifying the suspected cause:

- **Repeat:** run the test hundreds or thousands of times.
- **Shuffle order:** randomize test order to expose pollution.
- **Constrain resources:** reduce CPU cores, add CPU load, throttle I/O, or limit memory.
- **Perturb timing:** inject random delays, or run under a sanitizer or debugger that changes scheduling.
- **Parallelize:** run the test alongside itself or its neighbors to expose contention.
- **Pin the seed:** if the failure printed a random seed, rerun with exactly that seed.

#### Step 3: Capture Evidence

- Keep full logs, core dumps, message traces, and timestamps from **failing runs**, not just passing ones.
- Record the random seeds, wall-clock times, and ordering used.
- For middleware-based systems, record message traffic (for example, a bag-file-style recording) so the failing interaction can be replayed.
- Keep a **last-known-good vs first-known-bad** comparison of environment variables, dependency versions, and configuration.

#### Step 4: Isolate (Bisect)

- **Order bisection:** if a test fails only after other tests, bisect the preceding tests to find the polluter (see the pytest example below).
- **Resource bisection:** vary CPU count, memory limit, or network availability until the failure appears or disappears.
- **Code bisection:** use a commit bisect, but run each step enough times to be statistically confident, because a flake can make a "good" commit look bad. Use the detection formula above to choose $N$.

#### Step 5: Fix the Root Cause, Then Verify

After applying a fix, rerun the test the same large number of times and confirm the failure rate drops to zero over a sample size large enough to be convincing (use $N \ge \ln(1-c)/\ln(1-p)$ with the **previous** flake rate as $p$).

### Diagnosis Tooling by Framework

#### Repeat and Shuffle Tests

**GoogleTest (C++):**



```
./tests --gtest_repeat=500 --gtest_shuffle --gtest_random_seed=12345
./tests --gtest_repeat=-1 --gtest_break_on_failure        # repeat until failure
./tests --gtest_filter=MotorTest.Settles --gtest_repeat=1000
```

**Catch2 (v3):**



```
./tests --order rand --rng-seed 12345
./tests "[timing]" --order rand --rng-seed time
```

**pytest (Python):**



```
pytest --count=500 tests/test_motion.py::test_settles     # pytest-repeat
pytest -p randomly -p "randomly_seed=12345"               # pytest-randomly (prints the seed)
pytest -x --lf                                            # stop at first failure, rerun last failed
pytest -n auto                                            # xdist: parallel execution exposes contention
```

**Note:** option names and plugin behavior vary by version. For example, `pytest-randomly` accepts `-p randomly_seed=N` syntax in some versions and `--randomly-seed=N` in others [Unverified: confirm against the plugin version you install].

**Ceedling / Unity (embedded C):** each test file builds to its own executable, so repeat it from a shell loop.

**Robot Framework:** use `--randomize` to shuffle test or suite order and `--rerunfailed output.xml` to rerun only failures.



```
robot --randomize all:12345 tests/
robot --rerunfailed results/output.xml --output rerun.xml tests/
```

#### Stress Loop (Framework-Agnostic)

```bash
#!/usr/bin/env bash
# repeat_until_fail.sh -- run a command up to N times and stop on the first failure.
set -u
N="${1:?usage: $0 N command...}"; shift
for i in $(seq 1 "$N"); do
  if ! "$@" > "run_${i}.log" 2>&1; then
    echo "FAILED on iteration $i (see run_${i}.log)"
    exit 1
  fi
  rm -f "run_${i}.log"      # keep only failing logs
done
echo "No failure in $N runs"
```

Combine it with resource pressure to widen the timing window:

```bash
# Constrain to one CPU and run in parallel with a CPU hog (Linux).
taskset -c 0 ./repeat_until_fail.sh 1000 ./tests --gtest_filter=Motor*
```

#### Find a Polluting Test (Order Bisection in pytest)

```python
# bisect_pollution.py -- find which earlier test makes `victim` fail.
import subprocess
import sys

def fails(test_ids, victim):
    cmd = ["pytest", "-q", "-p", "no:randomly", *test_ids, victim]
    return subprocess.run(cmd, capture_output=True).returncode != 0

def find_polluter(candidates, victim):
    """Binary search; assumes a single polluter and a deterministic failure given the order."""
    if not fails(candidates, victim):
        return None
    lo, hi = 0, len(candidates)
    while hi - lo > 1:
        mid = (lo + hi) // 2
        if fails(candidates[lo:mid], victim):
            hi = mid
        else:
            lo = mid
    return candidates[lo]

if __name__ == "__main__":
    victim = sys.argv[1]
    candidates = sys.argv[2:]
    print("Polluter:", find_polluter(candidates, victim))
```

**Note:** this sketch assumes a single polluter and that pollution is deterministic for a fixed order. If two tests combine to cause the failure, a simple binary search can miss it. Use a delta-debugging algorithm for that case.

#### Sanitizers and Race Detectors (C and C++)



```
cmake -DCMAKE_CXX_FLAGS="-fsanitize=thread -g -O1" ..        # ThreadSanitizer: data races
cmake -DCMAKE_CXX_FLAGS="-fsanitize=address,undefined -g" .. # AddressSanitizer + UBSan
valgrind --tool=helgrind ./tests                              # lock-order and race analysis
```

ThreadSanitizer and AddressSanitizer cannot be combined in one build. Run them as separate CI jobs.

### Fix Patterns

#### 1. Replace Sleeps With Condition-Based Waits

A fixed sleep guesses at timing. Waiting for a condition with a timeout is both faster on average and more reliable.

**Flaky:**

```python
def test_arm_reaches_target(arm):
    arm.move_to(0.5)
    time.sleep(0.5)                      # hope it's done
    assert abs(arm.position - 0.5) < 0.01
```

**Robust:**

```python
import time

def wait_until(predicate, timeout=5.0, interval=0.01):
    """Poll `predicate` until it returns truthy or the timeout expires."""
    deadline = time.monotonic() + timeout
    while time.monotonic() < deadline:
        if predicate():
            return True
        time.sleep(interval)
    return False

def test_arm_reaches_target(arm):
    arm.move_to(0.5)
    assert wait_until(lambda: abs(arm.position - 0.5) < 0.01, timeout=5.0), \
        f"arm stuck at {arm.position}"
```

Use `time.monotonic()` for deadlines. Wall-clock time (`time.time()`) can jump due to NTP adjustments.

**C++ equivalent using a condition variable:**

```cpp
#include <chrono>
#include <condition_variable>
#include <mutex>

class Latch {
public:
  void set() { { std::lock_guard<std::mutex> g(m_); ready_ = true; } cv_.notify_all(); }
  bool wait_for(std::chrono::milliseconds t) {
    std::unique_lock<std::mutex> l(m_);
    return cv_.wait_for(l, t, [&] { return ready_; });   // predicate guards spurious wakeups
  }
private:
  std::mutex m_;
  std::condition_variable cv_;
  bool ready_ = false;
};
```

#### 2. Inject Clocks Instead of Reading Wall Time

```cpp
struct Clock { virtual ~Clock() = default; virtual double now() const = 0; };

class FakeClock : public Clock {
public:
  double now() const override { return t_; }
  void advance(double dt) { t_ += dt; }
private:
  double t_ = 0.0;
};

// Control logic takes `const Clock&`; tests advance time deterministically with no sleeping.
```

This removes real-time dependence from control-loop and timeout logic and makes the tests fast.

#### 3. Seed and Log Randomness

```python
import os, random
import numpy as np
import pytest

@pytest.fixture(autouse=True)
def seeded_rng(request):
    seed = int(os.environ.get("TEST_SEED", random.SystemRandom().randrange(2**32)))
    random.seed(seed)
    np.random.seed(seed)
    # Print the seed so a failing run can be replayed exactly.
    request.node.add_report_section("setup", "seed", f"TEST_SEED={seed}")
    return seed
```

Replay a failure with `TEST_SEED=<value> pytest ...`.

#### 4. Isolate State and Resources

- Use per-test temporary directories (`tmp_path` in pytest) and per-test objects rather than module-level globals.
- Reset singletons in teardown, or avoid singletons in favor of dependency injection.
- Allocate **ephemeral ports** (bind to port 0 and read back the assigned port) instead of hard-coding them.
- Give each parallel worker its own namespace (for example, a unique middleware domain or topic prefix).
- Use a lock or lease for shared physical hardware so two jobs never drive the same rig at once.

```python
import socket

def free_port():
    with socket.socket() as s:
        s.bind(("127.0.0.1", 0))
        return s.getsockname()[1]
```

**Note:** there is a small window between closing the probe socket and the real service binding the port, so another process could claim it. Where possible, let the service bind to port 0 itself and report its port.

#### 5. Use Tolerances for Floating-Point and Physical Quantities

```python
assert measured == pytest.approx(expected, abs=1e-3)       # not ==
```

For physical systems, choose tolerances from the **measured noise distribution** of the sensor or actuator rather than by guesswork. For example, set the tolerance to several standard deviations of the observed noise $\sigma$:

$$\text{tolerance} = k\sigma \quad (k \text{ chosen per the acceptable false-failure rate})$$

A larger $k$ lowers the false-failure rate but also widens the range of real defects the test can miss. Pick $k$ deliberately and document the reasoning.

#### 6. Make Async and Message-Passing Tests Deterministic

- Wait for **readiness** (for example, a subscriber count or an explicit "ready" message) before publishing.
- Do not assert on message **ordering** across independent channels unless the system guarantees it.
- Use bounded queues with explicit timeouts, and assert on the received **set** of results when order is not part of the contract.
- Prefer a test harness that steps a simulation or scheduler manually over one that runs in real time.

#### 7. Control Simulation Determinism

- Use a fixed physics step size, a fixed solver iteration count, and a fixed seed.
- Prefer **lockstep** simulation (the test advances the simulation) over real-time simulation, so CI machine speed does not change the outcome.
- Where a physics engine is not bit-reproducible across platforms or thread counts, compare results with tolerances and pin the simulator version [Unverified: reproducibility guarantees vary per engine and build].

#### 8. Stabilize Hardware-in-the-Loop Tests

- Add a **precondition check** (supply voltage, temperature, calibration status, homed position) and **skip or fail with an infrastructure error** if it is not met. This keeps rig problems separate from software failures.
- Return the rig to a **known baseline state** in setup (home the axes, clear faults, reset counters).
- Track which physical rig ran each test. If one rig accounts for most failures, the problem is the rig, not the software.
- Schedule periodic calibration and consumable replacement (cables, connectors, grippers) as part of rig maintenance.

#### 9. Eliminate External Dependencies

- Vendor or cache test assets (maps, models, datasets) in a local artifact store.
- Use recorded responses or local fakes for network services.
- Pin dependency versions with lockfiles so a transitive upgrade cannot silently change behavior.

### Management Lifecycle

A flaky test needs an owner and a deadline. Without them, a quarantine becomes a permanent graveyard.

```mermaid
stateDiagram-v2
    [*] --> Healthy
    Healthy --> Suspected: Fails on unchanged code
    Suspected --> Confirmed: Repeat runs show flake rate above threshold
    Suspected --> Healthy: Cannot reproduce after N runs
    Confirmed --> Quarantined: Removed from blocking gate, still runs
    Quarantined --> InFix: Ticket assigned to owner with deadline
    InFix --> Verifying: Fix merged
    Verifying --> Healthy: Zero failures over verification runs
    Verifying --> Quarantined: Failure recurs
    Quarantined --> Deleted: Value does not justify cost, owner approves
```

#### Detection Strategies

| Strategy | How It Works | Trade-off |
| --- | --- | --- |
| **Rerun on failure** | If a test fails and then passes on retry with the same commit, flag it as flaky | Cheap and effective; misses tests that fail consistently on one machine |
| **Scheduled repeat runs** | Run the full suite (or a subset) many times nightly on a fixed commit | Gives accurate flake rates; costs compute |
| **Historical analysis** | Mine CI history for tests with mixed pass/fail on identical commits, or pass/fail alternation across commits that did not touch the test's code | No extra runs; needs good result storage |
| **Pre-merge stress** | Run newly added or modified tests N times before merging | Stops new flakes entering the suite; adds latency |
| **Order randomization** | Shuffle test order in CI | Surfaces pollution; failures need seed logging to be actionable |

#### Quarantine Policy

A workable policy has explicit thresholds and deadlines. The values below are illustrative starting points, not universal standards [Inference]:

1. **Trigger:** a test is flagged when it fails and passes on the same commit, or its measured flake rate exceeds a threshold (for example, above 1% over the last 100 runs).
2. **Action:** move it to a non-blocking quarantine group. It **still runs** and still reports, so its flake rate stays visible and a fix can be verified.
3. **Ownership:** assign an owner automatically (code owner of the test or the component it covers) and file a ticket with failure logs attached.
4. **Deadline:** set a fix-by date. Escalate or delete the test if the date passes.
5. **Exit:** reinstate the test after a verification run (for example, zero failures in a sample size chosen with the detection formula).

**Quarantine marker examples:**

```python
# pytest: custom marker, excluded from the blocking job
@pytest.mark.quarantine(reason="JIRA-1234: servo settle timing", owner="motion-team")
def test_servo_settles():
    ...
```



```
pytest -m "not quarantine"          # blocking gate
pytest -m "quarantine" --junitxml=quarantine.xml    # non-blocking, reported separately
```

```cpp
// GoogleTest: prefix convention, run with --gtest_filter=-*DISABLED_*
// DISABLED_ tests are compiled but skipped by default; run them with --gtest_also_run_disabled_tests.
TEST(ServoTest, DISABLED_SettlesWithinDeadline) { /* JIRA-1234 */ }
```



```
# Catch2: the leading-dot tag hides a test from default runs
TEST_CASE("servo settles within deadline", "[.quarantine][servo]") { ... }
./tests "[quarantine]"        # run hidden tests explicitly
```

```robot
*** Test Cases ***
Servo Settles Within Deadline
    [Tags]    quarantine    JIRA-1234
    ...
```



```
robot --exclude quarantine tests/          # blocking gate
robot --include quarantine tests/          # non-blocking group
```

**Warning:** `DISABLED_` in GoogleTest and a hidden tag in Catch2 prevent the tests from running at all in the default job. If you want quarantined tests to keep reporting results, run them in a separate non-blocking job.

#### Retries: Use With Discipline

Automatic retries reduce noise but can hide real defects, particularly rare race conditions that are genuine bugs.

```python
# pytest-rerunfailures
@pytest.mark.flaky(reruns=2, reruns_delay=1)
def test_rig_handshake(): ...
```



```
pytest --reruns 2 --reruns-delay 1 --only-rerun TimeoutError
```

**Guidelines:**

- **Record every retry** as an event. A test that passes only on retry should be reported as "flaky pass", not plain "pass".
- **Restrict retries** to known failure types (for example, infrastructure timeouts), not all exceptions.
- **Cap** the number of retries (commonly 1 to 2).
- **Do not retry** tests covering safety logic without investigating, because a rare failure there can be a real hazard.
- Track the **retry rate** as a health metric. A rising retry rate means debt is accumulating.

#### Metrics and Dashboards

| Metric | Definition | Use |
| --- | --- | --- |
| **Per-test flake rate** | Failures on unchanged code / total runs | Prioritize which flakes to fix first |
| **Suite flake rate** | Fraction of CI runs that failed but passed on rerun | Overall pipeline health |
| **Mean time to quarantine** | Time from first detection to quarantine | Process responsiveness |
| **Mean time to fix** | Time from quarantine to reinstatement | Ownership and prioritization health |
| **Quarantine size and age** | Count and age distribution of quarantined tests | Detects a growing graveyard |
| **Retry rate** | Fraction of test executions that needed retry | Hidden-cost indicator |
| **Wasted CI minutes** | Compute spent on reruns of flaky failures | Business justification for investment |
| **Failure clustering** | Failures grouped by machine, rig, time of day, or load | Points to environmental causes |

**Prioritization heuristic:** rank flaky tests by $\text{impact} = \text{flake rate} \times \text{runs per day} \times \text{blast radius}$, where blast radius reflects how many developers or pipelines the test blocks. Treat this as a triage aid rather than an exact measure [Inference].

### Example: Flaky Test Diagnosed and Fixed End to End

#### The Flaky Test

A test verifies that a gripper reports "closed" after receiving a close command from a simulated controller.

```python
# test_gripper.py  (flaky)
import time
from gripper import Gripper, SimBus

def test_gripper_closes():
    bus = SimBus()
    g = Gripper(bus)
    g.start()                         # spawns a background thread that polls the bus
    bus.send("CLOSE")
    time.sleep(0.05)                  # (1) arbitrary delay
    assert g.state == "CLOSED"        # (2) races with the background thread
```

#### Symptoms

The test passes locally and fails about 3% of the time in CI, mostly on loaded runners.

#### Diagnosis

1. **Quantify:** `pytest --count=500 test_gripper.py::test_gripper_closes` yields about 15 failures out of 500 runs, which confirms a 3% flake rate.
2. **Amplify:** running with `taskset -c 0` plus a CPU hog raises the failure rate sharply, which points to a timing or scheduling cause rather than pollution or environment.
3. **Inspect:** the failing assertion message shows `state == "OPENING"`. The background thread had not yet processed the message when the assertion ran. This matches the **timing and async** category.
4. **Check for a product bug:** reading `g.state` from the test thread while the worker thread writes it is an unsynchronized read. Run the code under ThreadSanitizer (or Python's thread-safety review) to confirm whether the production code has a real race, not just the test.

#### Fix

```python
# test_gripper.py  (robust)
import threading
from gripper import Gripper, SimBus

def test_gripper_closes():
    bus = SimBus()
    closed = threading.Event()
    g = Gripper(bus, on_state_change=lambda s: closed.set() if s == "CLOSED" else None)
    g.start()
    try:
        bus.send("CLOSE")
        assert closed.wait(timeout=5.0), f"gripper stuck in {g.state}"
    finally:
        g.stop()                       # deterministic cleanup; no leaked thread
```

Changes made:

- The sleep is replaced by waiting on an **event** with a generous timeout. The test is faster when the system is fast and still passes when it is slow.
- Cleanup happens in `finally`, which removes leaked threads that could pollute later tests.
- State exposure uses a callback, which gives the production code a safe observation mechanism instead of polling a shared attribute.

#### Verification

Rerun with `--count=2000` under the same stress conditions and confirm zero failures. The observed 3% prior flake rate implies a verification sample of at least $\ln(0.05)/\ln(0.97) \approx 98$ runs for 95% confidence, so 2000 runs gives a wide margin.

### CI Pipeline Integration

```mermaid
flowchart LR
    A[Commit / PR] --> B[Blocking job: tests excluding quarantine]
    B -->|Fail| C{Rerun failed tests once}
    C -->|Passes on rerun| D[Record flaky pass event + notify owner]
    C -->|Fails again| E[Report real failure]
    B -->|Pass| F[Merge allowed]
    D --> F
    A --> G[Non-blocking job: quarantined tests]
    G --> H[Flake-rate store]
    D --> H
    I[Nightly repeat-run job] --> H
    H --> J[Dashboard + auto-ticketing + quarantine decisions]
```

**Example GitHub Actions-style job fragments** (illustrative; adapt to your CI system):

```yaml
jobs:
  blocking-tests:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - run: pip install -r requirements-dev.txt
      - run: pytest -m "not quarantine" --reruns 1 --junitxml=results.xml
      - uses: actions/upload-artifact@v4
        if: always()
        with: { name: test-results, path: results.xml }

  quarantine-tests:
    runs-on: ubuntu-latest
    continue-on-error: true            # non-blocking
    steps:
      - uses: actions/checkout@v4
      - run: pip install -r requirements-dev.txt
      - run: pytest -m quarantine --junitxml=quarantine.xml

  nightly-repeat:
    if: github.event_name == 'schedule'
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - run: pip install -r requirements-dev.txt
      - run: pytest --count=50 -p randomly --junitxml=nightly.xml
```

### Prevention: Design and Process Practices

- **Write deterministic-by-default tests:** inject clocks, seeds, and I/O seams. Treat `sleep` in a test as a code smell.
- **Separate test levels:** run fast, hermetic unit tests as the blocking gate. Push slow, hardware-dependent tests to dedicated non-blocking or scheduled jobs with their own owners.
- **Use hermetic environments:** containers or pinned toolchains reduce "works on my machine" differences.
- **Randomize order in CI:** pollution surfaces early, while the change that caused it is still fresh.
- **Stress new tests:** require new or modified tests to pass a repeat run (for example, 50 to 100 repetitions) before merge.
- **Log for diagnosis:** make failures self-describing by printing seeds, versions, environment, timing, and state at the point of failure.
- **Review test code:** apply the same rigor as production code, including a check for timing assumptions and shared state.
- **Fix, don't normalize:** treat each flake as a defect with an owner. Avoid a culture that accepts "just rerun it."

### Common Anti-Patterns

| Anti-Pattern | Why It Fails | Better Approach |
| --- | --- | --- |
| Increasing the sleep until the test passes | Slower suite; flake rate drops but does not reach zero | Wait on a condition with a timeout |
| Retrying everything 3 to 5 times | Hides real race conditions and defects | Cap retries, restrict by exception type, report flaky passes |
| Deleting a flaky test without analysis | Loses coverage and may hide a real bug | Diagnose first; delete only after an explicit value-versus-cost decision |
| Permanently quarantining | Coverage silently erodes | Owner plus deadline plus escalation |
| Blaming "the CI machine" without evidence | Real bugs go unfixed | Reproduce under constrained resources and compare environments |
| Asserting exact floating-point equality | Platform-dependent failures | Tolerance-based assertions grounded in measured noise |
| Sharing mutable global state across tests | Order-dependent failures | Per-test fixtures and dependency injection |

**Note:** the thresholds, retry counts, repeat counts, and tool option names in this reference are starting points. Appropriate values depend on suite size, hardware cost, and risk tolerance, and tool behavior may vary by version and platform.

**Conclusion**

Flaky tests are a nondeterminism problem with a systematic solution: quantify the flake rate, reproduce it by amplifying the suspected cause, capture evidence from failing runs, isolate by bisection, and fix the root cause. Condition-based waits, injected clocks, seeded randomness, isolated state, tolerance-based assertions, and deterministic simulation remove most flakes at the source. A management lifecycle of detect, quarantine, assign, fix, verify, and reinstate, backed by flake-rate metrics and clear ownership, keeps the suite trustworthy while the fixes land. In robotics and automation, separating software faults from rig and hardware faults is especially important, and rare intermittent failures in safety-relevant logic should be examined as potential real defects before they are labeled flakes.

**Related Topics**

- Deterministic simulation and lockstep testing for robotics
- Hardware-in-the-loop rig management, calibration, and health checks
- Test doubles and dependency injection for clocks, buses, and sensors
- Concurrency testing: ThreadSanitizer, Helgrind, and stress scheduling
- Delta debugging and automated test-order minimization
- Statistical process control for test and rig health metrics
- Property-based testing and seeded randomized testing
- Record-and-replay debugging for message-passing systems
- CI observability: test analytics, flake dashboards, and auto-ticketing
- Mutation testing to evaluate whether stabilized tests still catch defects
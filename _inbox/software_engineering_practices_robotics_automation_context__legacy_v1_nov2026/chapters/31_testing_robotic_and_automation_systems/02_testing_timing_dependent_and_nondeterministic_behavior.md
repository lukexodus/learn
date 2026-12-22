## Testing Timing Dependent and Nondeterministic Behavior


### Overview

**Timing-dependent behavior** is behavior whose correctness depends on *when* events occur: deadlines, periods, timeouts, ordering of asynchronous messages, and the relative speed of concurrent components. **Nondeterministic behavior** is behavior in which the same inputs can legitimately or accidentally produce different outputs or event orderings across runs. Both are central in robotics and automation, where control loops run at fixed rates, sensors and actuators communicate asynchronously, multiple threads and processes share state, and the physical world adds noise that software cannot control.

Conventional test techniques assume that a test is a pure function from input to output. When time and nondeterminism are involved, that assumption fails. A test can pass a thousand times and fail on the thousand-and-first because a thread was scheduled differently. The task is therefore to (1) **classify** the source of nondeterminism, (2) **remove or control** it where it is not part of the specification, and (3) **judge** it statistically or by property where it is part of the specification.

**Key Points**

- Separate **essential nondeterminism** (part of the specified behavior: randomized planners, noisy sensors, concurrent message arrival) from **accidental nondeterminism** (unseeded RNGs, wall-clock reads, data races, uninitialized memory). Remove the accidental kind and specify the essential kind with properties or statistics.
- The strongest technique for timing logic is to **make time a controllable input** (an injected clock or a simulated scheduler), so tests run instantly and deterministically.
- Real-time properties (deadlines, jitter, latency) cannot be fully verified with a virtual clock. They need measurement on the target with a real-time configuration and a tail-aware statistical analysis.
- Concurrency bugs are *schedule-dependent*. Use detectors (ThreadSanitizer, Helgrind), stress, schedule perturbation, and systematic exploration to expand the set of interleavings tested.
- Evaluate **distributions and extremes** (percentiles, maximum, miss counts), not means.
- Every nondeterministic test must **log the seed, ordering, and environment** so a failure can be replayed.

### Terminology

| Term | Definition |
| --- | --- |
| **Deterministic test** | A test whose outcome is fully determined by its inputs and the code version |
| **Nondeterminism** | Variation in behavior across runs given identical nominal inputs |
| **Race condition** | Outcome depends on the relative timing of events or accesses |
| **Data race** | Concurrent, unsynchronized access to the same memory location where at least one access is a write |
| **Interleaving / schedule** | A particular ordering of operations from concurrent threads or processes |
| **Deadlock** | Two or more tasks wait on each other indefinitely |
| **Priority inversion** | A high-priority task is blocked by a lower-priority task holding a shared resource |
| **Jitter** | Variation in the period or latency of a nominally periodic event |
| **Latency** | Delay between a stimulus and the corresponding response |
| **Deadline** | The latest time by which a response must complete |
| **Hard / soft real time** | Missing a deadline is a system failure (hard) or a quality degradation (soft) |
| **WCET** | Worst-case execution time of a task on given hardware |
| **Virtual / injected clock** | A time source supplied to the code under test, controlled by the test |
| **Seed** | Initial value of a pseudo-random generator, recorded for replay |
| **Record and replay** | Capturing nondeterministic inputs or schedules and re-executing them deterministically |

### Sources of Timing Dependence and Nondeterminism

```mermaid
mindmap
  root((Nondeterminism sources))
    Software
      Thread scheduling
      Data races
      Unseeded randomness
      Hash and container ordering
      Wall-clock reads
      Garbage collection pauses
      Uninitialized memory
    Middleware and OS
      Message arrival order
      Network latency and loss
      Interrupts and preemption
      Timer resolution and drift
      CPU frequency scaling
    Hardware and physical
      Sensor noise
      Actuator lag and wear
      Clock drift between devices
      Thermal and power effects
    Algorithmic
      Randomized planners
      Sampling-based methods
      Parallel reduction order
      Floating-point accumulation order
    Environment
      Other processes and load
      Humans and moving obstacles
      Lighting and weather
```

| Source | Mechanism | Robotics Example |
| --- | --- | --- |
| **Thread scheduling** | The OS chooses which runnable thread executes; results vary by load | Control thread and logging thread interleave differently each run |
| **Message ordering** | Independent channels have no cross-channel ordering guarantee | Pose and laser scan messages arrive in different order |
| **Timers and sleeps** | Sleep granularity and wakeup latency vary | A 10 ms loop wakes at 10.0 to 14.5 ms under load |
| **Wall-clock dependence** | Code reads system time, which can jump (NTP) or differ per machine | Timeout logic misfires after a clock adjustment |
| **Unseeded randomness** | RNG state differs per run | Sampling-based planner returns a different valid path each time |
| **Floating-point order** | Parallel or reordered summation changes rounding | Multithreaded point-cloud reduction yields slightly different sums |
| **Container ordering** | Hash-based containers iterate in unspecified order | Iterating a map of device IDs produces different command order |
| **Garbage collection and allocation** | Pauses occur at unpredictable moments | A managed-language node pauses 30 ms mid-cycle |
| **Hardware variability** | Sensor noise, thermal drift, cache and bus contention | Encoder reading jitter; DMA contention delays an ADC read |
| **Distributed clocks** | Devices have different time bases and drift | Camera and IMU timestamps disagree by a growing offset |

### Classifying a Behavior Before Testing It

The correct testing approach depends on the kind of nondeterminism.

```mermaid
flowchart TD
    A[Observed variability] --> B{Is the variation part of the specification?}
    B -->|No: accidental| C{Can the source be controlled?}
    C -->|Yes| D[Eliminate: seed RNG, inject clock, fix order, synchronize]
    C -->|No| E[Detect and bound: sanitizers, stress, tolerance, monitoring]
    B -->|Yes: essential| F{What is specified?}
    F -->|A valid set of outputs| G[Property / invariant oracle]
    F -->|A distribution or rate| H[Statistical oracle with confidence bounds]
    F -->|A timing bound| I[Percentile and maximum latency measurement on target]
    F -->|Any of several orderings| J[Order-insensitive comparison and schedule exploration]
```

### Strategy 1: Make Time a Controllable Input

The single most effective technique for timing logic is to remove the dependency on real time. Code that reads the wall clock or sleeps cannot be tested quickly or deterministically. Code that receives a **clock abstraction** can be driven by a test.

#### Principle

Replace direct calls to `now()`, `sleep()`, and timers with an injected interface. In production the interface is backed by a monotonic system clock. In tests it is backed by a **fake clock** that the test advances explicitly.

#### C++ Example: Injected Clock and a Timeout Watchdog

```cpp
// clock.hpp
#pragma once
#include <chrono>

struct Clock {
  using time_point = std::chrono::steady_clock::time_point;
  virtual ~Clock() = default;
  virtual time_point now() const = 0;
};

struct SteadyClock : Clock {
  time_point now() const override { return std::chrono::steady_clock::now(); }
};

class FakeClock : public Clock {
public:
  time_point now() const override { return t_; }
  void advance(std::chrono::milliseconds d) { t_ += d; }
private:
  time_point t_{};   // starts at the clock's epoch; only the test moves it
};
```

```cpp
// watchdog.hpp
#pragma once
#include <chrono>
#include "clock.hpp"

class Watchdog {
public:
  Watchdog(const Clock& clock, std::chrono::milliseconds timeout)
      : clock_(clock), timeout_(timeout), last_kick_(clock.now()) {}

  void kick() { last_kick_ = clock_.now(); }
  bool expired() const { return clock_.now() - last_kick_ > timeout_; }

private:
  const Clock& clock_;
  std::chrono::milliseconds timeout_;
  Clock::time_point last_kick_;
};
```

```cpp
// watchdog_test.cpp (GoogleTest)
#include <gtest/gtest.h>
#include "watchdog.hpp"

using namespace std::chrono_literals;

TEST(WatchdogTest, DoesNotExpireBeforeTimeout) {
  FakeClock clock;
  Watchdog wd(clock, 100ms);
  clock.advance(100ms);
  EXPECT_FALSE(wd.expired());      // boundary: exactly at timeout is not expired
}

TEST(WatchdogTest, ExpiresAfterTimeout) {
  FakeClock clock;
  Watchdog wd(clock, 100ms);
  clock.advance(101ms);
  EXPECT_TRUE(wd.expired());
}

TEST(WatchdogTest, KickResetsTimer) {
  FakeClock clock;
  Watchdog wd(clock, 100ms);
  clock.advance(80ms);
  wd.kick();
  clock.advance(80ms);
  EXPECT_FALSE(wd.expired());      // 80 ms since last kick, not 160 ms
}
```

The three tests run in microseconds, have no `sleep`, and cannot flake because of load. They also test the exact boundary, which real-time testing could not do reliably.

#### Python Example: Injected Clock and a Retry Policy

```python
# retry.py
import time
from typing import Callable

class RetryPolicy:
    def __init__(self, attempts: int, delay_s: float,
                 sleep: Callable[[float], None] = time.sleep):
        self.attempts, self.delay_s, self._sleep = attempts, delay_s, sleep

    def run(self, fn):
        last_exc = None
        for i in range(self.attempts):
            try:
                return fn()
            except ConnectionError as exc:
                last_exc = exc
                if i < self.attempts - 1:
                    self._sleep(self.delay_s * (2 ** i))   # exponential backoff
        raise last_exc
```

```python
# test_retry.py
import pytest
from retry import RetryPolicy

def test_backoff_delays_are_exponential():
    slept = []
    calls = {"n": 0}

    def flaky():
        calls["n"] += 1
        if calls["n"] < 3:
            raise ConnectionError("down")
        return "ok"

    policy = RetryPolicy(attempts=5, delay_s=0.1, sleep=slept.append)  # no real sleeping
    assert policy.run(flaky) == "ok"
    assert slept == [0.1, 0.2]            # exact, instant, deterministic

def test_gives_up_after_max_attempts():
    policy = RetryPolicy(attempts=3, delay_s=0.0, sleep=lambda s: None)
    with pytest.raises(ConnectionError):
        policy.run(lambda: (_ for _ in ()).throw(ConnectionError("down")))
```

#### Using Library Facilities

Many ecosystems provide time-control utilities (for example, fake-timer facilities in test libraries, or a simulated-time source in robotics middleware). Where a middleware supports a simulated clock topic, run the system under test with simulated time and have the test publish clock ticks, so every timer and rate limiter follows test-controlled time. Verify the exact mechanism and API for the middleware and version you use [Unverified].

#### Limits of Virtual Time

- It verifies **logic** (timeouts, backoff, state transitions), not **real-time performance**.
- It assumes code uses only the injected clock. A stray `std::chrono::steady_clock::now()` or `time.time()` call bypasses it. Enforce this with code review, a lint rule, or a banned-API check.
- Components that rely on real hardware timers, interrupts, or OS scheduling must still be tested in real time on the target.

### Strategy 2: Waiting Correctly in Asynchronous Tests

When a test must run real asynchronous code, replace fixed sleeps with **condition-based waits** bounded by a timeout. A fixed sleep guesses at timing; a condition wait synchronizes on the actual event.

```python
import time

def wait_until(predicate, timeout=5.0, interval=0.005, message="condition not met"):
    """Poll until predicate() is truthy; fail with a clear message on timeout."""
    deadline = time.monotonic() + timeout
    last = None
    while time.monotonic() < deadline:
        last = predicate()
        if last:
            return last
        time.sleep(interval)
    raise AssertionError(f"timeout after {timeout}s: {message}")

def test_node_publishes_status(node, subscriber):
    node.start()
    msg = wait_until(lambda: subscriber.latest(), timeout=3.0, message="no status message")
    assert msg.state == "READY"
```

**Rules of thumb**

- Use `time.monotonic()` (or `std::chrono::steady_clock`) for deadlines. Wall-clock time can jump.
- Make the **timeout generous** (it is only reached on failure) and the **poll interval small**. Passing runs finish as soon as the condition holds.
- Prefer **events, futures, latches, or condition variables** over polling when the code under test exposes them.
- Wait for **readiness** (subscriber connected, service available) before publishing, to avoid lost messages.
- A timeout failure message should state what was being waited for and the last observed state.

```cpp
#include <chrono>
#include <condition_variable>
#include <mutex>

class Event {
public:
  void set() { { std::lock_guard<std::mutex> g(m_); set_ = true; } cv_.notify_all(); }
  bool wait_for(std::chrono::milliseconds t) {
    std::unique_lock<std::mutex> l(m_);
    return cv_.wait_for(l, t, [&] { return set_; });  // predicate form handles spurious wakeups
  }
private:
  std::mutex m_;
  std::condition_variable cv_;
  bool set_ = false;
};
```

### Strategy 3: Controlling Randomness

Randomness is nondeterministic by design, but a *pseudo*-random generator is deterministic given its seed. The goal is reproducibility without giving up randomized exploration.

**Practices**

- Pass an explicit RNG object or seed into the code under test rather than using a hidden global generator.
- In randomized tests, **generate a seed per run, print it, and allow overriding it** by environment variable or command-line option.
- Prefer a **local generator instance** over seeding global state, so tests do not influence each other.

```python
# conftest.py
import os, random
import numpy as np
import pytest

@pytest.fixture
def rng(request):
    seed = int(os.environ.get("TEST_SEED", random.SystemRandom().randrange(2**32)))
    request.node.add_report_section("setup", "seed", f"TEST_SEED={seed}")
    return np.random.default_rng(seed)
```

```python
def test_planner_always_returns_valid_path(rng, make_world, planner):
    for _ in range(100):
        world = make_world(rng)                       # randomized scenario
        path = planner.plan(world, seed=int(rng.integers(2**31)))
        assert path.is_collision_free(world)          # property, not a specific path
```

Replay a failure with `TEST_SEED=<printed value> pytest ...`.

```cpp
// C++: explicit, loggable seeding
#include <random>
#include <iostream>

std::mt19937_64 make_rng(unsigned long long seed) { return std::mt19937_64(seed); }

// in the test:
const auto seed = std::random_device{}();
std::cout << "seed=" << seed << "\n";                 // ensure it appears in failure output
auto rng = make_rng(seed);
```

**Note:** the C++ standard specifies the algorithms of the random engines (such as `std::mt19937_64`), but the distribution classes (such as `std::normal_distribution`) are implementation-defined, so the same seed can give different sequences across standard libraries. If cross-platform reproducibility matters, implement the distribution yourself or pin the toolchain.

### Strategy 4: Testing Concurrency

Concurrency defects are **schedule-dependent**: they appear only under particular interleavings. A single run exercises one schedule out of a vast number.

#### The Challenge Quantified

For $k$ threads each executing $n$ atomic steps, the number of distinct interleavings is the multinomial coefficient:

$$\frac{(kn)!}{(n!)^k}$$

For $k=2$ and $n=10$, this is $\binom{20}{10} = 184{,}756$. For $k=3$ and $n=10$ it exceeds $5.5 \times 10^{12}$. Exhaustive schedule enumeration is infeasible for realistic code, so testing samples or intelligently explores the schedule space.

#### Techniques

| Technique | Mechanism | What It Finds | Limitation |
| --- | --- | --- | --- |
| **Data-race detectors** (ThreadSanitizer, Helgrind) | Instrument memory accesses and synchronization to detect unsynchronized conflicting accesses | Data races, some lock-order violations | Reports only races that actually occur in the observed run; slows execution |
| **Lock-order analysis** | Track acquisition order of locks | Potential deadlocks, even if not triggered | May report false positives |
| **Stress testing** | Run with many threads, high load, many repetitions | Races with a reasonable hit probability | Cannot prove absence; rare schedules may still be missed |
| **Schedule perturbation** | Inject random yields or delays at synchronization points | Races sensitive to timing | Perturbation can mask bugs that need exact timing |
| **Systematic schedule exploration** | A controlled scheduler enumerates or samples interleavings (for example, bounded or randomized scheduling) | Concurrency bugs with small-depth triggers | Needs a framework or instrumented primitives; scales poorly |
| **Model checking** | Explore states of a model of the concurrent protocol | Deadlocks, safety and liveness violations in the *model* | Model must faithfully reflect the code |
| **Record and replay** | Capture a schedule or inputs and re-execute deterministically | Reproducing a one-off failure | Recording overhead; may not capture all nondeterminism |

#### Running Sanitizers



```
# ThreadSanitizer: data races (separate build; cannot combine with AddressSanitizer)
cmake -DCMAKE_BUILD_TYPE=RelWithDebInfo -DCMAKE_CXX_FLAGS="-fsanitize=thread -g -O1" ..
./tests --gtest_repeat=200

# AddressSanitizer + UBSan: memory errors and undefined behavior
cmake -DCMAKE_CXX_FLAGS="-fsanitize=address,undefined -g" ..

# Valgrind Helgrind: lock-order and race analysis
valgrind --tool=helgrind ./tests
```

#### A Race and Its Fix

```cpp
// Racy: two threads update `count_` without synchronization.
class Counter {
public:
  void inc() { ++count_; }          // data race when called from multiple threads
  int get() const { return count_; }
private:
  int count_ = 0;
};
```

```cpp
#include <atomic>
#include <thread>
#include <vector>
#include <gtest/gtest.h>

class SafeCounter {
public:
  void inc() { count_.fetch_add(1, std::memory_order_relaxed); }
  int get() const { return count_.load(std::memory_order_relaxed); }
private:
  std::atomic<int> count_{0};
};

TEST(SafeCounterTest, ConcurrentIncrementsAreNotLost) {
  SafeCounter c;
  constexpr int kThreads = 8, kIters = 100000;
  std::vector<std::thread> ts;
  for (int i = 0; i < kThreads; ++i)
    ts.emplace_back([&] { for (int j = 0; j < kIters; ++j) c.inc(); });
  for (auto& t : ts) t.join();
  EXPECT_EQ(c.get(), kThreads * kIters);
}
```

Run the test many times, and run it under ThreadSanitizer. The unsynchronized version may pass this test on a given run by luck (lost updates are probabilistic), while ThreadSanitizer flags the race itself even in a run where the final count happened to be correct. This illustrates why **detectors beat output checks** for races.

#### Deadlock and Liveness Tests

- Give every blocking wait in a test a **timeout**, so a deadlock becomes a clear failure instead of a hung pipeline.
- Use a **global test timeout** in the runner (for example, a per-test timeout plugin or CTest `TIMEOUT`).
- Acquire multiple locks in a **consistent global order**, or use scoped multi-lock facilities, and test with lock-order analysis enabled.

```python
# pytest-timeout: any hang becomes a failure with a stack dump
# pip install pytest-timeout
# pytest --timeout=30 --timeout-method=thread
```

### Strategy 5: Order-Insensitive and Set-Based Assertions

When a system legitimately produces results in varying order, the oracle must not depend on that order.

```python
from collections import Counter

def test_all_sensor_messages_delivered(bus, publishers):
    for p in publishers:
        p.publish_burst(100)
    received = wait_for_messages(bus, expected=len(publishers) * 100, timeout=5.0)

    # Order across independent publishers is not guaranteed: compare as multisets.
    assert Counter(m.id for m in received) == Counter(
        (p.name, i) for p in publishers for i in range(100)
    )

    # Order *within* one publisher's stream IS guaranteed: check it per-source.
    for p in publishers:
        seq = [m.seq for m in received if m.source == p.name]
        assert seq == sorted(seq)
```

Assert only the ordering guarantees that the system actually provides (for example, per-channel ordering), and compare everything else as sets or multisets.

### Strategy 6: Measuring Real-Time Behavior

Virtual time verifies logic. **Real-time properties must be measured** on the real target under representative load.

#### What to Measure

| Quantity | Definition | Why It Matters |
| --- | --- | --- |
| **Period** | Time between consecutive activations of a periodic task | Control stability depends on the sample period |
| **Jitter** | Deviation of the period (or latency) from nominal | Excess jitter degrades control quality |
| **Latency** | Stimulus-to-response delay (sensor to actuator) | Bounds reaction time and phase margin |
| **Execution time** | Duration of a task body | Input to schedulability analysis |
| **Deadline misses** | Count of activations finishing after deadline | Direct failure indicator for hard real time |
| **Queue depth / drops** | Backlog and lost messages | Indicates overload |

#### Statistics for Timing Data

Report the **distribution**, not just the mean: minimum, median, high percentiles (95th, 99th, 99.9th), and **maximum**. Plot a histogram and a time series, because periodic spikes (for example, from a background task) are visible there and invisible in a mean.

The mean can look excellent while rare spikes violate the deadline. For hard real-time requirements, the **observed maximum is only a lower bound on the true worst case**. A test cannot prove a worst-case bound. It can only fail to find a violation, so combine measurement with analysis (WCET analysis, schedulability analysis) for hard deadlines.

For periodic task sets, the utilization of $n$ tasks with execution times $C_i$ and periods $T_i$ is:

$$U = \sum_{i=1}^{n} \frac{C_i}{T_i}$$

On a single processor, $U \le 1$ is necessary for schedulability. For fixed-priority rate-monotonic scheduling, a classic sufficient test is $U \le n(2^{1/n} - 1)$. These bounds depend on accurate $C_i$ values and on the task model assumptions (independent tasks, deadlines equal to periods, negligible overhead). Confirm applicability to the real system [Inference].

#### Python Measurement Harness

```python
import time
import numpy as np

def measure_loop(step, period_s, iterations, warmup=50):
    """Run `step()` at a fixed rate; return actual start timestamps and per-step durations."""
    starts, durations = [], []
    next_t = time.perf_counter()
    for i in range(iterations + warmup):
        next_t += period_s
        t0 = time.perf_counter()
        step()
        t1 = time.perf_counter()
        if i >= warmup:                              # discard warmup (caches, JIT, lazy init)
            starts.append(t0)
            durations.append(t1 - t0)
        delay = next_t - time.perf_counter()
        if delay > 0:
            time.sleep(delay)
    return np.array(starts), np.array(durations)

def summarize_timing(starts, durations, period_s):
    periods = np.diff(starts)
    dev = np.abs(periods - period_s)
    return {
        "n": len(periods),
        "period_mean_ms": periods.mean() * 1e3,
        "jitter_p99_ms": np.percentile(dev, 99) * 1e3,
        "jitter_max_ms": dev.max() * 1e3,
        "exec_p99_ms": np.percentile(durations, 99) * 1e3,
        "exec_max_ms": durations.max() * 1e3,
    }

def test_control_step_timing(control_step):
    starts, durations = measure_loop(control_step, period_s=0.010, iterations=5000)
    s = summarize_timing(starts, durations, 0.010)
    assert s["jitter_p99_ms"] <= 1.0, s
    assert s["exec_max_ms"] <= 5.0, s              # budget well inside the 10 ms period
```

**Note:** a general-purpose OS and a managed-language runtime provide no hard timing guarantees, so this harness yields indicative results. Authoritative timing evidence for hard real-time systems comes from the real target, a real-time kernel or RTOS configuration, and hardware or low-overhead tracing timestamps [Inference].

#### Practical Measurement Concerns

- **Observer effect.** Logging, printing, and debuggers perturb timing. Buffer measurements in memory and write them after the run, or use low-overhead tracing.
- **Warm-up.** Discard initial iterations (cache warm-up, lazy initialization, just-in-time compilation).
- **Representative load.** Measure while other tasks, network traffic, and I/O run at realistic or worst-case levels.
- **Fixed platform configuration.** Pin the CPU frequency governor, isolate cores, set real-time scheduling priorities, and record the kernel and configuration so results are comparable.
- **Duration.** Rare spikes need long runs. Use the detection formula below to size the run.
- **Clock source.** Use a monotonic, high-resolution clock, and be aware of its resolution and of cross-core consistency.

#### Sizing a Run to See Rare Events

If a timing violation occurs with probability $p$ per activation, and activations are treated as independent, the probability of observing at least one violation in $N$ activations is $1-(1-p)^N$. To observe it with confidence $c$:

$$N \ge \frac{\ln(1-c)}{\ln(1-p)}$$

For $p = 10^{-4}$ and $c = 0.95$, $N \approx 29{,}956$ activations. At a 100 Hz loop that is about 5 minutes. For $p = 10^{-6}$ it is about $3 \times 10^{6}$ activations, or roughly 8.3 hours at 100 Hz. Violations often cluster around load events and are not independent, so these figures are estimates [Inference].

### Strategy 7: Statistical Oracles for Essential Nondeterminism

When variation is part of the specified behavior (a randomized planner's success rate, a noisy sensor's error distribution), judge **aggregates over many trials** against pre-declared acceptance criteria.

For $s$ successes in $n$ trials, require evidence that the true rate meets a threshold by using a confidence bound rather than the point estimate. The Wilson score interval is well behaved for small $n$ and for rates near 0 or 1.

```python
import math

def wilson_lower_bound(successes: int, trials: int, z: float = 1.96) -> float:
    if trials == 0:
        return 0.0
    p = successes / trials
    denom = 1 + z**2 / trials
    centre = p + z**2 / (2 * trials)
    margin = z * math.sqrt(p * (1 - p) / trials + z**2 / (4 * trials**2))
    return (centre - margin) / denom

def test_docking_success_rate(run_docking_trial):
    trials = 150
    successes = sum(run_docking_trial(seed=s) for s in range(trials))   # fixed seeds
    lower = wilson_lower_bound(successes, trials)
    assert lower >= 0.90, f"{successes}/{trials}: lower 95% bound {lower:.3f} < 0.90"
```

**Guidelines**

- **Pre-register** the trial count, seeds, and threshold. Choosing them after seeing results inflates false-pass rates.
- **Use fixed seeds in CI** so the verdict is repeatable, and run a larger randomized-seed campaign on a schedule to explore more of the space.
- **Control the false-failure rate.** A statistical test that fails 1 time in 20 on correct code will be treated as flaky. Choose the threshold and trial count so the false-failure probability is acceptably small.
- **Distinguish a regression test from a requirement test.** A regression test compares the new distribution with the previous release (for example, with a two-sample test or a tolerance on the success rate). A requirement test compares with a specification threshold.

### Strategy 8: Property-Based and Metamorphic Testing

When the exact output varies or is unknown, assert properties that must hold for every valid output.

```python
from hypothesis import given, strategies as st, settings

@settings(deadline=None, max_examples=300)
@given(st.lists(st.floats(min_value=-10, max_value=10, allow_nan=False), min_size=2, max_size=200))
def test_filter_output_bounded_by_input(samples):
    out = moving_average(samples, window=5)
    assert min(samples) - 1e-9 <= min(out) and max(out) <= max(samples) + 1e-9   # invariant

@given(st.floats(min_value=0.1, max_value=5.0), st.floats(min_value=0.1, max_value=5.0))
def test_scaling_time_scales_trajectory_duration(speed_a, speed_b):
    # metamorphic: doubling speed halves duration (within tolerance)
    d1 = plan_duration(distance=10.0, speed=speed_a)
    d2 = plan_duration(distance=10.0, speed=2 * speed_a)
    assert d2 == pytest.approx(d1 / 2, rel=1e-6)
```

Property-based frameworks print the failing input and a shrunk minimal example, and many allow replay via a recorded seed or example database. Check your framework's reproduction facility [Unverified].

### Strategy 9: Simulation and Deterministic Scheduling

For systems with many interacting nodes, run the system under a **deterministic, lockstep simulation** in which the test controls simulation time and message delivery.

- **Lockstep time.** The test advances simulation time in fixed steps. Nothing happens between steps. Results do not depend on host speed.
- **Deterministic physics settings.** Fix step size, solver, iteration counts, and seeds. Pin the simulator version.
- **Real-time factor.** If simulation must run in real time, monitor RTF. An RTF below 1 means the simulator is slower than real time and timing-sensitive tests will behave differently, so treat RTF below an agreed threshold as a test infrastructure failure instead of a software failure.

$$\text{RTF} = \frac{t_{sim}}{t_{wall}}$$

- **Controlled message delivery.** A test harness or simulated network can deliver messages in a chosen order, with chosen delays and drops, to exercise specific interleavings deliberately.

```python
class SimulatedNetwork:
    """Deterministic message bus: the test decides what is delivered and when."""
    def __init__(self):
        self._queue = []            # (deliver_at, seq, dest, msg)
        self._seq = 0
        self.now = 0.0

    def send(self, dest, msg, delay=0.0):
        self._queue.append((self.now + delay, self._seq, dest, msg))
        self._seq += 1              # tie-breaker keeps ordering deterministic

    def advance(self, dt):
        self.now += dt
        due = sorted(m for m in self._queue if m[0] <= self.now)
        self._queue = [m for m in self._queue if m[0] > self.now]
        for _, _, dest, msg in due:
            dest.receive(msg)

def test_command_arriving_before_config_is_handled(node):
    net = SimulatedNetwork()
    net.send(node, ("COMMAND", "start"), delay=0.00)    # arrives first
    net.send(node, ("CONFIG", {"rate": 10}), delay=0.05)  # arrives second
    net.advance(0.1)
    assert node.state == "WAITING_FOR_CONFIG"           # specified handling of reordered startup
```

By controlling delivery order, the test deliberately constructs an interleaving that might occur only rarely on a real network, which turns a probabilistic race into a deterministic test case.

### Strategy 10: Fault and Timing Injection

Inject timing faults to verify that the system handles late, missing, or reordered data and clock anomalies.

| Fault | Injection Method | Expected Behavior to Verify |
| --- | --- | --- |
| **Delayed message** | Delay a topic or channel by a configured amount | Stale-data detection, timeout, safe fallback |
| **Dropped message** | Discard a fraction of messages (seeded) | Graceful handling, retransmission or interpolation |
| **Reordered messages** | Swap delivery order | Sequence-number handling, no corruption |
| **Duplicated message** | Deliver twice | Idempotent handling |
| **Clock jump** | Step the injected clock forward or backward | Monotonic-time logic unaffected; no spurious timeouts |
| **Clock drift between devices** | Skew timestamps of one source | Time-synchronization and association logic |
| **CPU starvation** | Run a competing load or lower the test process priority | Deadline-miss detection, degraded mode |
| **Task overrun** | Force a step to exceed its budget | Overrun detection and recovery |
| **Slow consumer** | Throttle a subscriber | Bounded queues, backpressure, no unbounded growth |

```python
import random

class ChaosChannel:
    """Wraps a channel with seeded delay, drop, and reorder faults."""
    def __init__(self, inner, seed=0, drop_p=0.0, max_delay_s=0.0, reorder_p=0.0):
        self.inner, self.rng = inner, random.Random(seed)
        self.drop_p, self.max_delay_s, self.reorder_p = drop_p, max_delay_s, reorder_p
        self._held = []

    def send(self, msg, now):
        if self.rng.random() < self.drop_p:
            return                                              # dropped
        delay = self.rng.uniform(0.0, self.max_delay_s)
        self._held.append((now + delay, msg))
        if self.rng.random() < self.reorder_p and len(self._held) > 1:
            self._held[-1], self._held[-2] = self._held[-2], self._held[-1]

    def deliver_due(self, now):
        due = [m for t, m in self._held if t <= now]
        self._held = [(t, m) for t, m in self._held if t > now]
        for m in due:
            self.inner.send(m)
```

Because the fault generator is **seeded**, any failure it uncovers can be replayed exactly.

### Strategy 11: Record and Replay

Capture the nondeterministic inputs of a failing run and re-execute them deterministically.

- **Input recording.** Log sensor messages with timestamps, plus configuration and random seeds. Replay them into the software with a controllable clock. This reproduces *software-side* behavior given the same inputs, but not physical effects.
- **Schedule recording.** Some tools record thread schedules or system calls so a concurrent execution can be replayed. These tools have overhead and platform limits [Unverified: availability and maturity vary].
- **Trace-based verification.** Record event traces with timestamps and check them offline against timing and ordering properties, including temporal-logic monitors.
- **Minimize the recording.** Trim to the shortest segment that triggers the failure, to make regression tests small and fast.

```python
def replay(recording, node, clock):
    """Feed recorded (timestamp, topic, payload) events into a node using controlled time."""
    for ts, topic, payload in sorted(recording, key=lambda e: e[0]):
        clock.set(ts)                       # simulated time follows the recording
        node.on_message(topic, payload)
    return node.outputs
```

### Choosing Techniques by Problem

| Problem | First-Choice Technique | Supporting Techniques |
| --- | --- | --- |
| Timeout, retry, debounce, watchdog logic | Injected fake clock | Boundary-value tests |
| Asynchronous event arrival | Condition-based waits with timeout | Readiness handshakes, events and latches |
| Intermittent crash or corruption | Sanitizers plus repetition | Stress, schedule perturbation, record and replay |
| Suspected data race | ThreadSanitizer / Helgrind | Code review of shared state, atomics or locks |
| Suspected deadlock | Timeouts, lock-order analysis | Model checking of the locking protocol |
| Unordered message arrival | Set/multiset and per-channel order assertions | Simulated network with controlled delivery |
| Randomized algorithm | Seeded properties and invariants | Statistical acceptance over many seeds |
| Control-loop jitter and latency | Measurement on target under load | Percentile and maximum analysis, tracing |
| Hard deadline guarantee | WCET and schedulability analysis plus on-target measurement | Long soak runs, overload tests |
| Distributed clock issues | Timestamp-skew injection | Time-sync monitoring |
| Failure seen once in the field | Record and replay | Minimized regression recording |
| Noisy sensor-driven behavior | Tolerance bands from measured noise | Statistical oracle, seeded noise models |

### Example: Testing a Debounced Emergency-Stop Monitor

**Specification.** An e-stop monitor samples a button input every 5 ms. The button must read "pressed" for at least 20 ms (debounce) before the monitor latches a stop. A latched stop must propagate to the motor-enable output within 10 ms. Contact bounce shorter than 20 ms must not latch.

```python
# estop.py
class EstopMonitor:
    def __init__(self, clock, debounce_s=0.020):
        self.clock, self.debounce_s = clock, debounce_s
        self._pressed_since = None
        self.latched = False

    def sample(self, pressed: bool):
        now = self.clock.now()
        if pressed:
            if self._pressed_since is None:
                self._pressed_since = now
            if now - self._pressed_since >= self.debounce_s - 1e-12:   # tolerance for float time
                self.latched = True
        else:
            self._pressed_since = None
        return self.latched
```

```python
# test_estop.py
import pytest
from estop import EstopMonitor

class FakeClock:
    def __init__(self): self.t = 0.0
    def now(self): return self.t
    def advance(self, dt): self.t += dt

def run(monitor, clock, pattern, period=0.005):
    """pattern: sequence of booleans sampled every `period` seconds."""
    for pressed in pattern:
        monitor.sample(pressed)
        clock.advance(period)

def test_sustained_press_latches():
    clk = FakeClock(); m = EstopMonitor(clk)
    run(m, clk, [True] * 6)                 # 30 ms of pressed samples
    assert m.latched

def test_short_bounce_does_not_latch():
    clk = FakeClock(); m = EstopMonitor(clk)
    run(m, clk, [True, True, False, True, True, False, True])    # bounce, never 20 ms continuous
    assert not m.latched

@pytest.mark.parametrize("n_samples, expected", [
    (4, False),    # samples at 0,5,10,15 ms: 15 ms elapsed, below 20 ms
    (5, True),     # sample at 20 ms: reaches debounce threshold
])
def test_debounce_boundary(n_samples, expected):
    clk = FakeClock(); m = EstopMonitor(clk)
    run(m, clk, [True] * n_samples)
    assert m.latched is expected
```

**What this achieves.** The debounce *logic* is verified at its exact boundary with no sleeping and no flakiness. The remaining timing claim, that propagation to the motor-enable output completes within 10 ms on the real hardware, cannot be verified with a fake clock. It requires an on-target measurement with hardware timestamping, ideally with a high-percentile and maximum analysis under worst-case load, and, for a safety function, independent verification as required by the applicable safety standard.

### Diagnosing Intermittent Failures

```mermaid
flowchart TD
    A[Intermittent failure] --> B[Record seed, order, environment, logs]
    B --> C[Repeat many times to estimate rate]
    C --> D{Reproducible with fixed seed?}
    D -->|Yes| E[Debug deterministically]
    D -->|No| F{Fails under CPU stress or fewer cores?}
    F -->|Yes| G[Timing or concurrency: run sanitizers, add schedule perturbation]
    F -->|No| H{Fails only in suite, not alone?}
    H -->|Yes| I[Shared-state pollution: bisect test order]
    H -->|No| J{Fails on one machine or rig only?}
    J -->|Yes| K[Environment or hardware difference]
    J -->|No| L[Unobserved nondeterminism: add logging, record and replay]
    G --> M[Fix, then verify with large repeat run]
    I --> M
    K --> M
    L --> M
    E --> M
```

**Verification of a fix.** After a fix, rerun the test enough times that a recurrence would very probably have been seen. If the prior failure probability was $p$, then to be $c$-confident the failure is gone, run $N \ge \ln(1-c)/\ln(1-p)$ times (about 298 runs for $p=0.01$ at $c=0.95$), under the same stress conditions that exposed it.

### CI Practices for Timing and Nondeterminism

- **Separate test classes.** Run fast deterministic tests (fake clocks, seeded) as the blocking gate. Run real-time and stress tests as scheduled or non-blocking jobs on dedicated, calibrated hardware.
- **Randomize order and log the seed** so ordering-dependent failures are reproducible.
- **Repeat new tests** (for example, 50 to 100 runs) before merging, to catch obvious flakiness early.
- **Set timeouts** on every test and on the whole job to convert hangs into failures.
- **Run sanitizers** in dedicated jobs (thread and address/undefined behavior builds are separate).
- **Track timing trends.** Store latency and jitter percentiles per commit to detect gradual regressions, and alert on statistically meaningful shifts rather than single outliers.
- **Distinguish infrastructure failures.** Report a noisy host, low RTF, or an unhealthy rig separately from a software failure.
- **Version everything** that affects results: compiler, kernel, scheduler settings, simulator, and dependencies.

### Design Practices That Make Behavior Testable

1. **Inject time.** Take a clock or timer interface rather than reading system time.
2. **Inject randomness.** Take a seeded generator or a seed.
3. **Separate logic from scheduling.** Write core logic as pure functions or state machines driven by explicit events, and keep threads, timers, and I/O in a thin outer layer.
4. **Prefer message passing and immutable data** over shared mutable state, which shrinks the space of possible races.
5. **Define ordering guarantees explicitly** in interfaces, so tests know what to assert and what to leave unconstrained.
6. **Bound everything.** Use bounded queues, finite timeouts, and maximum retry counts, so failures are visible rather than silent.
7. **Expose observability.** Provide timestamps, sequence numbers, counters (drops, deadline misses, queue depth), and trace points for diagnosis.
8. **Make fault handling explicit.** Define behavior for late, missing, duplicated, and out-of-order data, and test each case.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Fixed `sleep()` to wait for asynchronous results | Slow and flaky tests | Condition-based waits with timeout; events and latches |
| Mean latency as the only timing metric | Rare deadline violations missed | Percentiles, maximum, and miss counts |
| Treating the observed maximum as the worst case | Unsafe confidence in hard deadlines | Combine measurement with WCET and schedulability analysis |
| Timing tests on a loaded or unrepresentative host | Misleading results | Dedicated target, fixed configuration, representative load |
| Unseeded or unlogged randomness | Irreproducible failures | Explicit seeds, printed on failure, overridable |
| Asserting message order that is not guaranteed | Spurious failures | Compare as sets; assert only guaranteed per-channel order |
| Relying on output checks to find data races | Races pass by luck | Use ThreadSanitizer or Helgrind plus stress |
| Sprinkling delays to "fix" a race | Race hidden, not removed | Fix synchronization; verify with detector |
| Code that bypasses the injected clock | Fake-clock tests silently invalid | Lint or banned-API checks; code review |
| Wall-clock time for deadlines and intervals | Clock jumps break logic | Monotonic clocks |
| Statistical tests with small sample size | Noisy verdicts, false passes | Pre-declared trial count and confidence bounds |
| Heavy logging inside timed sections | Observer effect distorts timing | Buffered or low-overhead tracing |
| Ignoring simulator real-time factor | Timing failures caused by slow host | Monitor RTF; use lockstep simulation |
| No timeout on blocking test operations | Deadlocks hang CI | Per-operation and per-test timeouts |
| Declaring a flake fixed after a few passes | Recurrence in production | Large verification run sized by prior failure rate |

**Note:** Thresholds, run counts, tolerances, and tool options in this reference are illustrative starting points. Appropriate values depend on the system's requirements, hardware, and risk level, and the behavior of tools and libraries may vary by version and platform. For safety-relevant timing functions, confirm required evidence with qualified safety and real-time engineers.

**Conclusion**

Timing-dependent and nondeterministic behavior is tested by first separating what is accidental from what is specified. Accidental nondeterminism is removed by injecting clocks, seeding and logging randomness, synchronizing shared state, and waiting on conditions rather than durations. Concurrency defects are exposed with race detectors, stress, schedule perturbation, and deterministic simulated schedulers, because a single run samples only one interleaving. Specified nondeterminism is judged by properties, metamorphic relations, order-insensitive comparison, and statistical acceptance criteria with confidence bounds. Real-time properties are measured on the real target under representative load, reported as distributions with tail percentiles and maxima, and complemented by analysis for hard deadlines, since measurement alone cannot prove a worst-case bound. Throughout, every nondeterministic run records its seed, ordering, and environment so that failures can be replayed, and fixes are verified with repeat runs sized to the observed failure rate.

**Related Topics**

- Flaky test diagnosis and management
- Real-time scheduling analysis and WCET estimation
- Concurrency testing with model checking and systematic schedule exploration
- Hardware-in-the-loop timing measurement and hardware timestamping
- Deterministic and lockstep simulation for robotics
- Signal Temporal Logic and runtime monitoring of timed traces
- Record-and-replay and tracing infrastructure for robotic systems
- Statistical hypothesis testing for stochastic software
- Fault injection and chaos testing for distributed control systems
- Time synchronization and clock-drift handling across devices
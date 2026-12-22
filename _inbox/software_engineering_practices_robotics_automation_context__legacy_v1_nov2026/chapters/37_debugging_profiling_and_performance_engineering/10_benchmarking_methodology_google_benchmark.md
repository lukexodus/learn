## Benchmarking Methodology (Google Benchmark)


### Overview

A benchmark is a controlled experiment that measures the cost (time, throughput, allocations, hardware events) of a piece of code under defined inputs and conditions. **Google Benchmark** is a C++ microbenchmarking library that automates the mechanical parts of that experiment:

- It repeats the code under test enough times to amortize timer overhead.
- It selects iteration counts automatically.
- It sweeps input sizes and reports throughput and custom counters.
- It computes repetition statistics and fits algorithmic complexity.
- It emits machine-readable JSON for regression tracking.

The library does not make a benchmark *valid*. Validity comes from methodology: asking a precise question, controlling the environment, preventing the compiler from deleting the work, using representative inputs, quantifying noise, and comparing results with appropriate statistics. This reference covers both the library API and the methodology around it, with robotics and automation examples such as kinematics, control steps, and grid operations.

### Why Methodology Matters in Robotics

| Robotics situation | Methodological consequence |
| --- | --- |
| Control loops with fixed periods (for example 1 kHz means a 1 ms budget) | Mean time is insufficient. Tail latency (p99, p99.9, max) determines whether deadlines are met. |
| Hardware differs between dev machine and target (x86 workstation vs. ARM SoC) | Benchmarks must run on the target hardware. Results do not transfer across microarchitectures. |
| Thermal throttling and DVFS on embedded boards | Frequency drift corrupts long runs, so pin clocks and monitor temperature. |
| Sensor inputs have structure (smooth trajectories, sparse scans) | Random or constant inputs can mislead branch predictors and caches. Use representative or recorded data. |
| Optimization decisions affect safety-relevant timing | Claims such as "30% faster" need statistical backing, not a single run. |
| Mixed workloads on shared cores and caches | An isolated microbenchmark is a lower bound on interference-free cost and must be complemented by system-level measurement. |

### Core Concepts and Terminology

| Term | Meaning in Google Benchmark |
| --- | --- |
| **Iteration** | One execution of the body of the `for (auto _ : state)` loop. The library chooses how many to run. |
| **Run / trial** | One invocation of the benchmark function with a given iteration count. The function may be invoked several times while the library calibrates. |
| **Repetition** | An independent, complete measurement (including calibration). Repetitions provide samples for variance and statistics. |
| **Aggregate** | A statistic over repetitions: mean, median, standard deviation, and coefficient of variation (cv) by default. |
| **Real time** | Wall-clock time (monotonic clock). Includes waiting, blocking, and scheduling. |
| **CPU time** | Time the thread (or process) spent executing on a CPU. |
| **Manual time** | Time supplied by the benchmark itself via `SetIterationTime`, for example for GPU, I/O, or custom timers. |
| **Counter** | A user-defined named metric (items/s, bytes/s, allocations per iteration, p99 latency, and so on). |
| **Argument** | An integer parameter (`state.range(i)`) used to sweep sizes or configurations. |

**Iterations versus repetitions.** Iterations *amortize* measurement overhead inside one measurement. Repetitions *quantify* variance across independent measurements. They answer different questions, and good methodology uses both.

### How Google Benchmark Measures

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 330" width="960" height="330" role="img" aria-labelledby="gb-title">

<title id="gb-title">Google Benchmark Measurement Structure (svg_diagram)</title>

<rect x="0" y="0" width="960" height="330" fill="`#ffffff`" />

<text x="480" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="`#111827`">Google Benchmark Measurement Structure (svg_diagram)</text>

<rect x="20" y="44" width="710" height="190" rx="8" fill="`#f9fafb`" stroke="`#6b7280`" stroke-dasharray="6 4" />

<text x="34" y="64" font-family="sans-serif" font-size="12" fill="`#374151`">Each repetition (independent measurement, repeated R times)</text>

<rect x="40" y="84" width="180" height="110" fill="`#e0f2fe`" stroke="`#0369a1`" />

<text x="130" y="112" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="`#111827`">Warm-up</text>

<text x="130" y="136" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#111827`">optional</text>

<text x="130" y="154" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#111827`">min_warmup_time</text>

<rect x="260" y="84" width="220" height="110" fill="`#fde68a`" stroke="`#b45309`" />

<text x="370" y="112" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="`#111827`">Calibration</text>

<text x="370" y="136" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#111827`">run 1, 10, 100 ... iterations</text>

<text x="370" y="154" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#111827`">until min_time is reached</text>

<rect x="520" y="84" width="190" height="110" fill="`#bbf7d0`" stroke="`#166534`" />

<text x="615" y="112" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="`#111827`">Final measured run</text>

<text x="615" y="136" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#111827`">N iterations</text>

<text x="615" y="154" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#111827`">timer wraps the loop</text>

<line x1="220" y1="139" x2="258" y2="139" stroke="`#374151`" stroke-width="2" marker-end="url(#arr)" />

<line x1="480" y1="139" x2="518" y2="139" stroke="`#374151`" stroke-width="2" marker-end="url(#arr)" />

<line x1="730" y1="139" x2="768" y2="139" stroke="`#374151`" stroke-width="2" marker-end="url(#arr)" />

<rect x="770" y="84" width="170" height="110" fill="`#fbcfe8`" stroke="`#9d174d`" />

<text x="855" y="112" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="`#111827`">Aggregates over</text>

<text x="855" y="130" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="`#111827`">R repetitions</text>

<text x="855" y="156" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#111827`">mean, median,</text>

<text x="855" y="172" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#111827`">stddev, cv</text>

<text x="480" y="266" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#111827`">Per-iteration time = total timed duration / N. Iterations amortize timer cost; repetitions quantify variance.</text>

<text x="480" y="290" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#111827`">The benchmark function is invoked once per trial, so code before the loop executes several times.</text>

<text x="480" y="314" text-anchor="middle" font-family="sans-serif" font-size="11" fill="`#374151`">Calibration details (growth factor, warm-up) are implementation details and may differ between library versions.</text>

</svg>

**Calibration.** The library starts with a small iteration count and grows it (by a bounded factor per step in current implementations) until the measured duration reaches the minimum time (default 0.5 s, configurable with `--benchmark_min_time`). The final run's total time divided by its iteration count is reported.

The reported per-iteration time with $N$ iterations, total timed duration $T_N$, and a timer overhead $\tau$ paid once per run is:

$$t_{iter} = \frac{T_N}{N}, \qquad \text{bias from timer overhead} \approx \frac{\tau}{N}$$

Calling `PauseTiming()`/`ResumeTiming()` *inside* the loop pays an overhead on every iteration instead. That overhead is typically large relative to sub-microsecond code, so avoid it for fast kernels.

**Time sources.** On Linux, real time comes from a monotonic clock and CPU time from per-thread or per-process CPU clocks. Granularity and overhead depend on the platform.

### Setup and Build

#### CMake Integration

```cmake
cmake_minimum_required(VERSION 3.16)
project(robot_bench LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

# Benchmarks must be built optimized. Release adds -O3 -DNDEBUG for GCC/Clang.
if(NOT CMAKE_BUILD_TYPE)
  set(CMAKE_BUILD_TYPE Release)
endif()

include(FetchContent)
set(BENCHMARK_ENABLE_TESTING OFF CACHE BOOL "" FORCE)        # skip the library's own tests
set(BENCHMARK_ENABLE_GTEST_TESTS OFF CACHE BOOL "" FORCE)
FetchContent_Declare(
  benchmark
  GIT_REPOSITORY https://github.com/google/benchmark.git
  GIT_TAG        v1.9.1        # pin an exact release tag that you have validated
)
FetchContent_MakeAvailable(benchmark)

add_executable(fk_bench fk_bench.cpp)
target_link_libraries(fk_bench PRIVATE benchmark::benchmark)   # use benchmark::benchmark_main if you omit BENCHMARK_MAIN()
```

Alternatives include distribution packages (for example `libbenchmark-dev` on Debian/Ubuntu), vcpkg, and Conan. Packaged versions can be much older than upstream, so verify which flags and APIs your version supports.

**Check the library's build type.** A debug build of the *library* emits a warning in the output header, and the JSON `context` records `library_build_type`. The benchmark code itself must also be compiled with the optimization flags and target options (`-march`, `-mcpu`, LTO) used in production. Benchmarking with `-march=native` and deploying a generic build, or the reverse, measures different code.

**Cross-compiling for a robot target.** Build with your CMake toolchain file, copy the binary to the target, run it there, and copy back the JSON (`--benchmark_out`). Google Benchmark needs a hosted OS with the C++ standard library, so for bare-metal microcontrollers use cycle counters instead (see the embedded section below).

### Writing Benchmarks

#### Minimal Benchmark

```cpp
#include <benchmark/benchmark.h>
#include <numeric>
#include <vector>

static void BM_VectorSum(benchmark::State& state) {
    std::vector<int> v(1024, 1);              // setup: outside the timed loop
    for (auto _ : state) {                    // only this loop is timed
        int sum = std::accumulate(v.begin(), v.end(), 0);
        benchmark::DoNotOptimize(sum);        // keep the result "used"
    }
}
BENCHMARK(BM_VectorSum);

BENCHMARK_MAIN();
```

Prefer `for (auto _ : state)` over `while (state.KeepRunning())` because the range-for form has lower per-iteration overhead.

**Output** (illustrative shape, not measured values):



```
Run on (<N> X <MHz> MHz CPU s)
CPU Caches:
  L1 Data <size> (x<n>)
  L2 Unified <size> (x<n>)
  L3 Unified <size> (x<n>)
Load Average: <x>, <y>, <z>
***WARNING*** CPU scaling is enabled, the benchmark real time measurements may be noisy ...
-------------------------------------------------------
Benchmark             Time             CPU   Iterations
-------------------------------------------------------
BM_VectorSum        <t> ns          <t> ns        <N>
```

Treat the header warnings (CPU scaling, debug library, high load average) as errors to fix before trusting any numbers.

#### Preventing Compiler Elimination

Compilers remove dead code, hoist loop-invariant computations, and constant-fold. A benchmark can then measure nothing.

| Tool | Effect |
| --- | --- |
| `benchmark::DoNotOptimize(x)` | Forces `x` to be treated as read and possibly modified. It prevents the value from being optimized away and hides its origin from the optimizer. |
| `benchmark::ClobberMemory()` | Acts as a compiler barrier: pending writes to memory must be committed, and memory must be assumed changed. It is useful after writing to buffers. |

```cpp
#include <algorithm>
#include <cmath>
#include <vector>

// WRONG: constant operand and unused result; the loop body may be folded away entirely.
static void BM_SinWrong(benchmark::State& state) {
    for (auto _ : state) {
        double r = std::sin(0.5);
    }
}

// BETTER: operand origin is hidden; result is consumed.
static void BM_SinRight(benchmark::State& state) {
    double x = 0.5;
    benchmark::DoNotOptimize(x);
    for (auto _ : state) {
        double r = std::sin(x);
        benchmark::DoNotOptimize(r);
    }
}

// Writes into a buffer: the pointer escapes and the stores must be committed.
static void BM_Fill(benchmark::State& state) {
    std::vector<float> buf(static_cast<std::size_t>(state.range(0)));
    for (auto _ : state) {
        std::fill(buf.begin(), buf.end(), 1.0f);
        benchmark::DoNotOptimize(buf.data());
        benchmark::ClobberMemory();
    }
}
BENCHMARK(BM_SinWrong);
BENCHMARK(BM_SinRight);
BENCHMARK(BM_Fill)->Arg(1 << 12);
```

**Verification habit:** if a result looks implausibly fast (for example sub-nanosecond for a loop doing real work), inspect the generated assembly (`objdump -d`, `perf annotate`, or a compiler explorer using the same flags). A time near the cost of an empty loop is a red flag.

**Inlining and translation units.** If the benchmark and function under test are in the same translation unit, the compiler may inline the function and specialize it to the benchmark's constants. If production code calls it across a library boundary, the real cost is different. Decide deliberately which situation you are modeling.

#### Parameterized Benchmarks

```cpp
static void BM_Fill(benchmark::State& state);   // as above; size from state.range(0)

// Geometric sweep, 1 Ki to 16 Mi elements
BENCHMARK(BM_Fill)->RangeMultiplier(4)->Range(1 << 10, 1 << 24);

// Linear sweep: 0, 256, 512, ..., 1024
BENCHMARK(BM_Fill)->DenseRange(0, 1024, 256);

// Explicit argument tuples with names for readable output
BENCHMARK(BM_Fill)->ArgNames({"points", "k"})->Args({1 << 10, 8})->Args({1 << 14, 8});

// Cartesian product of argument lists
BENCHMARK(BM_Fill)->ArgsProduct({{1 << 10, 1 << 14}, {1, 4, 16}});

// Per-argument ranges
BENCHMARK(BM_Fill)->Ranges({{1 << 10, 1 << 20}, {1, 8}});

// Programmatic generation
static void CustomArgs(benchmark::internal::Benchmark* b) {
    for (int n : {7, 12, 20}) b->Args({n});         // for example robot degrees of freedom
}
BENCHMARK(BM_Fill)->Apply(CustomArgs);
```

**Templates and captured parameters** let one benchmark body cover multiple types or configurations:

```cpp
template <typename Scalar>
static void BM_Axpy(benchmark::State& state) {
    const auto n = static_cast<std::size_t>(state.range(0));
    std::vector<Scalar> x(n, Scalar(1)), y(n, Scalar(2));
    const Scalar a = Scalar(0.5);
    for (auto _ : state) {
        for (std::size_t i = 0; i < n; ++i) y[i] += a * x[i];
        benchmark::DoNotOptimize(y.data());
        benchmark::ClobberMemory();
    }
}
BENCHMARK_TEMPLATE(BM_Axpy, float)->Range(1 << 10, 1 << 20);
BENCHMARK_TEMPLATE(BM_Axpy, double)->Range(1 << 10, 1 << 20);

enum class SolverKind { JacobianTranspose, DampedLeastSquares };
static void BM_Solve(benchmark::State& state, SolverKind kind) {
    for (auto _ : state) { /* run solver of the given kind on state.range(0) joints */ }
}
BENCHMARK_CAPTURE(BM_Solve, jt,  SolverKind::JacobianTranspose)->Arg(7);
BENCHMARK_CAPTURE(BM_Solve, dls, SolverKind::DampedLeastSquares)->Arg(7);
```

**Sweep sizes that straddle cache levels.** A single size hides the cache-capacity cliffs where the working set moves from L1 to L2, L3, and DRAM. Sweep from well inside L1 to well beyond the last-level cache of the target.

#### Setup, Teardown, Fixtures, and Pausing

The benchmark function is invoked once per calibration trial, so code before the loop runs several times. Keep it idempotent and cheap relative to the loop, or move it into fixtures or setup callbacks.

```cpp
#include <algorithm>
#include <cstdint>

// Fixture: per-benchmark state with SetUp/TearDown (newer releases pass State&;
// older releases use const State& for these overrides, so match your pinned version).
class GridFixture : public benchmark::Fixture {
public:
    void SetUp(::benchmark::State& state) override {
        n_ = static_cast<int>(state.range(0));
        grid_.assign(static_cast<std::size_t>(n_) * n_, 0);
        for (std::size_t i = 0; i < grid_.size(); i += 97) grid_[i] = 100;   // sparse obstacles
    }
    void TearDown(::benchmark::State&) override { grid_.clear(); grid_.shrink_to_fit(); }
protected:
    int n_ = 0;
    std::vector<std::uint8_t> grid_;
};

BENCHMARK_DEFINE_F(GridFixture, Inflate)(benchmark::State& state) {
    std::vector<std::uint8_t> out(grid_.size(), 0);
    for (auto _ : state) {
        for (int y = 1; y < n_ - 1; ++y)
            for (int x = 1; x < n_ - 1; ++x) {
                const std::size_t i = static_cast<std::size_t>(y) * n_ + x;
                out[i] = std::max({grid_[i], grid_[i - 1], grid_[i + 1],
                                   grid_[i - n_], grid_[i + n_]});
            }
        benchmark::DoNotOptimize(out.data());
        benchmark::ClobberMemory();
    }
    state.SetBytesProcessed(state.iterations() * static_cast<std::int64_t>(grid_.size()));
}
BENCHMARK_REGISTER_F(GridFixture, Inflate)->Arg(256)->Arg(1024)->Arg(4096);
```

**Pausing the timer** excludes per-iteration setup, but each `PauseTiming()`/`ResumeTiming()` pair has a measurable cost that can dwarf short operations:

```cpp
static void BM_Sort(benchmark::State& state) {
    const auto n = static_cast<std::size_t>(state.range(0));
    std::vector<int> master(n);
    std::iota(master.rbegin(), master.rend(), 0);            // descending input
    for (auto _ : state) {
        state.PauseTiming();
        std::vector<int> data = master;                       // fresh unsorted copy each iteration
        state.ResumeTiming();
        std::sort(data.begin(), data.end());
        benchmark::DoNotOptimize(data.data());
    }
}
BENCHMARK(BM_Sort)->Arg(1 << 16);
```

Sorting an already sorted array is not representative, which is why a fresh copy is needed here. If the operation under test takes well under a microsecond, restructure instead: pre-generate a batch of inputs and cycle through them, or time the setup separately and subtract it as a documented correction. Recent releases also provide `->Setup(fn)` and `->Teardown(fn)` callbacks (signature `void(const benchmark::State&)`) that run outside the timed region. Check your pinned version for availability and exact invocation frequency.

#### Throughput and Custom Counters

```cpp
state.SetItemsProcessed(state.iterations() * n);                       // items per second
state.SetBytesProcessed(state.iterations() * n * sizeof(double));      // bytes per second
state.SetLabel("planar-arm");                                          // free-text label

state.counters["joints"] = static_cast<double>(n);                     // constant value
state.counters["fk_rate"] = benchmark::Counter(
    static_cast<double>(state.iterations()), benchmark::Counter::kIsRate);   // per second
state.counters["allocs/iter"] = benchmark::Counter(
    static_cast<double>(alloc_delta), benchmark::Counter::kAvgIterations);   // divided by iterations
```

Useful `Counter` flags include `kIsRate` (divide by elapsed time), `kAvgIterations` (divide by iteration count), `kIsIterationInvariantRate` (rate where the value is per-iteration), and `kInvert`. Run with `--benchmark_counters_tabular=true` for a column-per-counter display.

For throughput expressed as a rate, with $W$ units of work per iteration:

$$\text{items/s} = \frac{W}{t_{iter}}$$

#### Empirical Complexity

```cpp
static void BM_Scan(benchmark::State& state) {
    std::vector<double> v(static_cast<std::size_t>(state.range(0)), 1.0);
    for (auto _ : state) {
        double s = 0.0;
        for (double x : v) s += x;
        benchmark::DoNotOptimize(s);
    }
    state.SetComplexityN(state.range(0));     // tell the fitter what N is
}
BENCHMARK(BM_Scan)->RangeMultiplier(2)->Range(1 << 8, 1 << 18)->Complexity(benchmark::oN);
// ->Complexity() with no argument asks the library to pick the best-fitting model
```

The report adds `_BigO` (fitted coefficient $c$ in $t \approx c \cdot f(N)$) and `_RMS` (relative fit error) rows. A large RMS means the assumed model is wrong. Cache-capacity effects commonly break clean $O(N)$ behavior at size boundaries, so interpret the fit with the sweep range in mind.

#### Choosing the Time Source

| Situation | Setting |
| --- | --- |
| Single-threaded, CPU-bound code | Default (CPU time and real time are nearly equal) |
| Blocking, I/O, sleeping, waiting on other threads, GPU | `->UseRealTime()` |
| Multi-threaded benchmarks | `->UseRealTime()`, and optionally `->MeasureProcessCPUTime()` |
| Time measured by something else (GPU events, device timestamps, per-iteration custom timing) | `->UseManualTime()` plus `state.SetIterationTime(seconds)` inside the loop |

**Multi-threaded benchmarks** run the same function on several threads:

```cpp
#include <atomic>
#include <cstdint>

static std::atomic<std::uint64_t> g_counter{0};

static void BM_AtomicCounter(benchmark::State& state) {
    if (state.thread_index() == 0) g_counter.store(0);       // setup once, by thread 0
    for (auto _ : state) {
        g_counter.fetch_add(1, std::memory_order_relaxed);
    }
    if (state.thread_index() == 0) benchmark::DoNotOptimize(g_counter.load());
}
BENCHMARK(BM_AtomicCounter)->ThreadRange(1, 8)->UseRealTime();
```

### Statistical Rigor

A single measurement is a sample from a noisy distribution. Frequency changes, interrupts, cache state, and scheduling all contribute.

#### Repetitions and Aggregates

```cpp
BENCHMARK(BM_Scan)->Arg(1 << 16)->Repetitions(15)->ReportAggregatesOnly(false);
```

```bash
# Console shows aggregates only; the JSON file keeps every repetition (needed for significance tests)
./bench --benchmark_repetitions=15 \
        --benchmark_display_aggregates_only=true \
        --benchmark_out=run.json --benchmark_out_format=json
```

`--benchmark_report_aggregates_only=true` suppresses the individual repetitions in *both* the console and file output. `--benchmark_display_aggregates_only=true` affects only the console. Use the latter when you need raw repetitions for later statistics.

Given $R$ repetition results $t_1 \dots t_R$:

$$\bar{t} = \frac{1}{R}\sum_{r=1}^{R} t_r, \qquad s = \sqrt{\frac{1}{R-1}\sum_{r=1}^{R}(t_r-\bar{t})^2}, \qquad CV = \frac{s}{\bar{t}}$$

An approximate 95% confidence interval for the mean, assuming roughly normal repetition means, is:

$$\bar{t} \pm t_{0.975,\,R-1}\,\frac{s}{\sqrt{R}}$$

For comparing a baseline and a new version, the relative change and speedup are:

$$\Delta = \frac{\bar{t}_{new}-\bar{t}_{base}}{\bar{t}_{base}}, \qquad S = \frac{\bar{t}_{base}}{\bar{t}_{new}}$$

Practical consequences:

- If $CV$ is 3%, differences of 1% are indistinguishable from noise. The standard error of the mean shrinks only as $1/\sqrt{R}$, so quadrupling repetitions halves the uncertainty.
- Prefer the **median** when the distribution is skewed by occasional interference spikes. Always look at $CV$ alongside the point estimate.
- A high $CV$ means fix the environment before collecting more data.

#### Custom Statistics

```cpp
#include <algorithm>
#include <vector>

BENCHMARK(BM_Scan)->Arg(1 << 16)->Repetitions(20)
    ->ComputeStatistics("max", [](const std::vector<double>& v) -> double {
        return *std::max_element(v.begin(), v.end());
    })
    ->ComputeStatistics("min", [](const std::vector<double>& v) -> double {
        return *std::min_element(v.begin(), v.end());
    });
```

The minimum across repetitions is sometimes used as a "least-interference" estimate of intrinsic cost. It is biased low and should be reported *alongside* the median, never instead of it.

#### Random Interleaving

Running all repetitions of benchmark A and then all of B lets slow drift (thermal, background load) masquerade as a difference between A and B. Interleaving the repetitions spreads drift across both:

```bash
./bench --benchmark_repetitions=15 --benchmark_enable_random_interleaving=true
```

#### Comparing Two Builds with compare.py

The repository ships `tools/compare.py`, which compares JSON outputs and can apply a Mann–Whitney U test (a non-parametric test of whether two sets of repetition results come from the same distribution). It needs the Python packages listed in `tools/requirements.txt` (NumPy and SciPy).

```bash
# Baseline and contender builds, same machine, same settings
./bench_base --benchmark_repetitions=15 --benchmark_display_aggregates_only=true \
             --benchmark_out=base.json --benchmark_out_format=json
./bench_new  --benchmark_repetitions=15 --benchmark_display_aggregates_only=true \
             --benchmark_out=new.json  --benchmark_out_format=json

python3 tools/compare.py benchmarks base.json new.json

# Compare two benchmarks inside one binary using regex filters
python3 tools/compare.py filters ./bench BM_FK_Alloc BM_FK_Into
```

The tool reports the relative change $(new-old)/old$ for time and CPU columns, plus a p-value when enough repetitions exist. A small p-value (below the chosen alpha, by default 0.05) indicates a statistically detectable difference. It does not say the difference is *large enough to matter*. Combine the p-value with an engineering threshold. A rough minimum of around 10 repetitions is commonly recommended for the test to be informative.

### Controlling the Environment

Noise sources are controllable. Reduce them before collecting data.

```bash
# 1. Fixed CPU frequency
sudo cpupower frequency-set -g performance

# 2. Disable turbo/boost where supported (otherwise frequency varies with load and temperature)
echo 1 | sudo tee /sys/devices/system/cpu/intel_pstate/no_turbo      # Intel intel_pstate
echo 0 | sudo tee /sys/devices/system/cpu/cpufreq/boost              # some AMD/acpi-cpufreq systems

# 3. Remove SMT sibling interference (optional but reduces noise)
echo off | sudo tee /sys/devices/system/smt/control

# 4. Pin to one core and disable address-space randomization for this process tree
setarch "$(uname -m)" -R taskset -c 3 ./fk_bench --benchmark_repetitions=15

# 5. Inspect the machine state the library reports
lscpu | grep -iE 'model name|mhz|cache'
```

| Factor | Mitigation |
| --- | --- |
| DVFS / frequency scaling | `performance` governor, fixed clocks, disable turbo |
| Thermal throttling (embedded boards) | Warm up to thermal steady state, monitor temperature, add cooling. On Jetson-class boards, set the maximum-performance power mode and lock clocks (`nvpmodel`, `jetson_clocks`). On Raspberry Pi, check throttling flags (`vcgencmd get_throttled`). |
| Scheduler migration and preemption | `taskset`, dedicated or isolated cores (`isolcpus`), optionally real-time priority (`chrt`), though real-time priorities can starve the system if the benchmark misbehaves |
| Interrupts and background daemons | Stop unnecessary services, steer IRQs away from benchmark cores, avoid running on a busy CI runner |
| ASLR-dependent cache and alignment effects | `setarch -R` for comparisons, and randomize across repetitions when studying robustness |
| Virtualization and containers | Prefer bare metal. Virtual machines may hide or distort hardware counters and add steal time. |
| Memory state | Same input data, same allocation pattern, same NUMA placement across runs |
| Different binaries layout (A/B) | Code alignment can shift results by a few percent. Interleave and repeat, and distrust tiny differences. |

The context header printed by the library (CPU scaling, load average, caches) and the JSON `context` object record some of this, and archiving them with results aids reproducibility.

### Methodology Workflow

```mermaid
flowchart TD
    A["Define question and metric (latency, throughput, allocations)"] --> B["Choose representative inputs and size sweep"]
    B --> C["Build Release with production flags; pin toolchain and library version"]
    C --> D["Control environment: governor, pinning, turbo, SMT, thermals"]
    D --> E["Write benchmark: exclude setup, prevent elision, fixed seeds"]
    E --> F["Sanity checks: scaling with N, assembly, counters"]
    F --> G["Run with repetitions and random interleaving"]
    G --> H{"CV low and results stable?"}
    H -- No --> D
    H -- Yes --> I["Compare baseline and contender (U test and effect size)"]
    I --> J{"Significant and material change?"}
    J -- Yes --> K["Profile for root cause; accept or reject the change"]
    J -- No --> L["Report no detectable difference"]
    K --> M["Archive JSON and context; gate regressions in CI"]
    L --> M
```

#### Validity Checklist for a Benchmark Design

| Property | Question to ask |
| --- | --- |
| Representativeness | Do inputs (sizes, distributions, access patterns, data from recorded runs) match deployment? |
| Isolation | Does the benchmark measure only the code of interest, not setup, I/O, logging, or data generation? |
| Repeatability | Do fixed seeds, pinned cores, and fixed clocks give the same result on re-run? |
| Stability | Is the coefficient of variation small enough to detect the effect size you care about? |
| Sensitivity | Does the benchmark actually respond when you make the code slower or faster on purpose? |
| Relevance | Does the metric (mean, p99, worst case) match the requirement (throughput vs. deadline)? |

### Tail Latency and Worst-Case Behavior

Google Benchmark reports the **average cost per iteration**, which hides tail behavior. For control loops, the distribution matters. A way to capture percentiles is to time each iteration yourself, feed it to the library through manual time, and expose percentiles as counters:

```cpp
#include <algorithm>
#include <array>
#include <chrono>
#include <vector>

struct JointPd {
    static constexpr std::size_t N = 7;
    std::array<double, N> kp{}, kd{};
    JointPd() { kp.fill(120.0); kd.fill(8.0); }
    void step(const std::array<double, N>& q_des, const std::array<double, N>& q,
              const std::array<double, N>& qd, std::array<double, N>& tau) const noexcept {
        for (std::size_t i = 0; i < N; ++i)
            tau[i] = kp[i] * (q_des[i] - q[i]) - kd[i] * qd[i];
    }
};

static void BM_ControlStepLatency(benchmark::State& state) {
    JointPd ctrl;
    std::array<double, JointPd::N> q_des{}, q{}, qd{}, tau{};
    q_des.fill(0.3); q.fill(0.1); qd.fill(0.01);

    std::vector<double> samples_ns;
    samples_ns.reserve(static_cast<std::size_t>(state.max_iterations));   // no allocation in the loop

    for (auto _ : state) {
        const auto t0 = std::chrono::steady_clock::now();
        ctrl.step(q_des, q, qd, tau);
        benchmark::DoNotOptimize(tau);
        benchmark::ClobberMemory();
        const auto t1 = std::chrono::steady_clock::now();
        const double ns = std::chrono::duration<double, std::nano>(t1 - t0).count();
        state.SetIterationTime(ns * 1e-9);     // reported time = our measurement
        samples_ns.push_back(ns);
    }

    if (!samples_ns.empty()) {
        std::sort(samples_ns.begin(), samples_ns.end());
        auto pct = [&](double p) {
            const auto idx = static_cast<std::size_t>(p * static_cast<double>(samples_ns.size() - 1));
            return samples_ns[idx];
        };
        state.counters["p50_ns"]  = pct(0.50);
        state.counters["p99_ns"]  = pct(0.99);
        state.counters["p999_ns"] = pct(0.999);
        state.counters["max_ns"]  = samples_ns.back();
    }
}
BENCHMARK(BM_ControlStepLatency)->UseManualTime()->Iterations(1'000'000)->Repetitions(5);
```

Caveats:

- The clock reads themselves cost time (typically tens of nanoseconds), so for very short functions the measurement resolves mostly timer overhead. Time a *batch* of calls, or accept that you are measuring "step plus timer".
- A fixed iteration count (`->Iterations(n)`) removes auto-calibration, giving a known sample count for percentile estimates. Tail percentiles need many samples: estimating p99.9 requires on the order of $10^4$ or more iterations at minimum, and more for stable estimates.
- Percentile counters are reported per repetition and then aggregated. For worst-case analysis, take the max across repetitions from the JSON rather than the mean of per-repetition maxima.
- A microbenchmark on an idle, pinned core gives an optimistic lower bound. Validate deadline behavior with the full system running (the real middleware, other tasks, cold caches), using tracing and latency-measurement tools.

### Verifying Allocation Behavior

Control paths often must not allocate. A counting global `operator new` in the *benchmark binary* turns this requirement into a measurable counter. See the complete example below.

### Hardware Performance Counters

Wall time says *that* something is slow. Hardware events help explain *why*. Google Benchmark can collect counters through libpfm on Linux when built with it:

```bash
# Library built with: cmake -DBENCHMARK_ENABLE_LIBPFM=ON ...
./fk_bench --benchmark_perf_counters=CYCLES,INSTRUCTIONS --benchmark_filter=BM_FK_Into
```

Event names come from libpfm and are platform-specific. Access may require adjusting `kernel.perf_event_paranoid` or running with elevated privileges, and virtual machines frequently expose no counters. Instruction counts are far less noisy than time, so they are a useful secondary signal when timing noise is high (for example on shared CI hardware). They do not capture memory stalls, so never use them as the sole metric. For deeper analysis, combine with `perf stat` and `perf record` on the benchmark binary.

### Output Formats and Command-Line Flags

| Flag | Purpose |
| --- | --- |
| `--benchmark_filter=<regex>` | Run only matching benchmarks |
| `--benchmark_list_tests=true` | List registered benchmarks without running them |
| `--benchmark_min_time=<t>s` or `<N>x` | Minimum measurement time, or a fixed iteration count (older releases accept a plain number of seconds) |
| `--benchmark_min_warmup_time=<s>` | Warm-up duration before measurement (recent releases) |
| `--benchmark_repetitions=<n>` | Independent repetitions per benchmark |
| `--benchmark_enable_random_interleaving=true` | Interleave repetitions across benchmarks to spread drift |
| `--benchmark_report_aggregates_only=true` | Report only aggregates, in console and file |
| `--benchmark_display_aggregates_only=true` | Aggregates only in console; the file keeps every repetition |
| `--benchmark_format=<console, json, csv>` | Console output format (the csv reporter is deprecated) |
| `--benchmark_out=<file>` with `--benchmark_out_format=json` | Write results to a file in addition to the console |
| `--benchmark_counters_tabular=true` | Show custom counters as table columns |
| `--benchmark_time_unit=<ns, us, ms, s>` | Override the display time unit |
| `--benchmark_perf_counters=<events>` | Collect hardware events (requires libpfm support) |
| `--benchmark_context=<key>=<value>` | Add custom key-value pairs to the output context |

Flag availability varies by version, so run `./bench --help` on your pinned build. Custom metadata can also be added in code with a custom `main` and `benchmark::AddCustomContext` (for example git SHA, compiler version, board name), which makes archived results self-describing:

```cpp
int main(int argc, char** argv) {
    benchmark::AddCustomContext("git_sha", GIT_SHA);          // macro supplied by the build system
    benchmark::AddCustomContext("target", "jetson-orin");
    benchmark::Initialize(&argc, argv);
    if (benchmark::ReportUnrecognizedArguments(argc, argv)) return 1;
    benchmark::RunSpecifiedBenchmarks();
    benchmark::Shutdown();
    return 0;
}
```

**Key JSON fields** (field set may vary slightly between versions): `context` (`date`, `host_name`, `executable`, `num_cpus`, `mhz_per_cpu`, `cpu_scaling_enabled`, `caches`, `load_avg`, `library_build_type`) and, per entry in `benchmarks`, `name`, `run_name`, `run_type` (`iteration` or `aggregate`), `repetitions`, `repetition_index`, `threads`, `iterations`, `real_time`, `cpu_time`, `time_unit`, `aggregate_name` (for aggregates), and any custom counters.

### Worked Example: Forward Kinematics and Allocation

This benchmark compares two implementations of planar $N$-link forward kinematics that return all link poses: a naive version that grows a `std::vector` on every call, and a version that writes into a caller-provided buffer. It also records allocations per iteration.

**Example**

```cpp
// fk_bench.cpp
#include <benchmark/benchmark.h>

#include <atomic>
#include <cmath>
#include <cstddef>
#include <cstdint>
#include <cstdlib>
#include <new>
#include <random>
#include <vector>

// ---- Allocation counter (benchmark binary only) ----
namespace { std::atomic<std::uint64_t> g_alloc_count{0}; }

void* operator new(std::size_t n) {
    g_alloc_count.fetch_add(1, std::memory_order_relaxed);
    if (void* p = std::malloc(n ? n : 1)) return p;
    throw std::bad_alloc{};
}
void operator delete(void* p) noexcept { std::free(p); }
void operator delete(void* p, std::size_t) noexcept { std::free(p); }
// Over-aligned and nothrow variants are not replaced; extend if your types need them.

// ---- Code under test ----
struct Pose2D { double x, y, theta; };

// Naive: vector grows by push_back, causing several allocations per call.
std::vector<Pose2D> fk_alloc(const double* q, const double* len, std::size_t n) {
    std::vector<Pose2D> poses;
    double x = 0.0, y = 0.0, th = 0.0;
    for (std::size_t i = 0; i < n; ++i) {
        th += q[i];
        x  += len[i] * std::cos(th);
        y  += len[i] * std::sin(th);
        poses.push_back({x, y, th});
    }
    return poses;
}

// Preallocated: caller owns the output buffer.
void fk_into(const double* q, const double* len, std::size_t n, Pose2D* out) noexcept {
    double x = 0.0, y = 0.0, th = 0.0;
    for (std::size_t i = 0; i < n; ++i) {
        th += q[i];
        x  += len[i] * std::cos(th);
        y  += len[i] * std::sin(th);
        out[i] = {x, y, th};
    }
}

// ---- Deterministic, runtime-generated inputs ----
struct Arm {
    std::vector<double> q, len;
    explicit Arm(std::size_t n) : q(n), len(n) {
        std::mt19937 rng(12345);                                   // fixed seed
        std::uniform_real_distribution<double> dq(-3.14159, 3.14159), dl(0.1, 0.5);
        for (std::size_t i = 0; i < n; ++i) { q[i] = dq(rng); len[i] = dl(rng); }
    }
};

static void BM_FK_Alloc(benchmark::State& state) {
    const auto n = static_cast<std::size_t>(state.range(0));
    Arm arm(n);
    const auto a0 = g_alloc_count.load(std::memory_order_relaxed);
    for (auto _ : state) {
        auto poses = fk_alloc(arm.q.data(), arm.len.data(), n);
        benchmark::DoNotOptimize(poses.data());
        benchmark::ClobberMemory();
    }
    const auto allocs = g_alloc_count.load(std::memory_order_relaxed) - a0;
    state.counters["allocs/iter"] =
        static_cast<double>(allocs) / static_cast<double>(state.iterations());
    state.SetItemsProcessed(state.iterations() * static_cast<std::int64_t>(n));   // joints per second
    state.SetComplexityN(state.range(0));
}

static void BM_FK_Into(benchmark::State& state) {
    const auto n = static_cast<std::size_t>(state.range(0));
    Arm arm(n);
    std::vector<Pose2D> out(n);
    const auto a0 = g_alloc_count.load(std::memory_order_relaxed);
    for (auto _ : state) {
        fk_into(arm.q.data(), arm.len.data(), n, out.data());
        benchmark::DoNotOptimize(out.data());
        benchmark::ClobberMemory();       // forces reloads of inputs and commits the stores
    }
    const auto allocs = g_alloc_count.load(std::memory_order_relaxed) - a0;
    state.counters["allocs/iter"] =
        static_cast<double>(allocs) / static_cast<double>(state.iterations());
    state.SetItemsProcessed(state.iterations() * static_cast<std::int64_t>(n));
    state.SetComplexityN(state.range(0));
}

BENCHMARK(BM_FK_Alloc)->RangeMultiplier(2)->Range(4, 128)->Complexity(benchmark::oN);
BENCHMARK(BM_FK_Into) ->RangeMultiplier(2)->Range(4, 128)->Complexity(benchmark::oN);
BENCHMARK_MAIN();
```

**Running**

```bash
cmake -S . -B build -DCMAKE_BUILD_TYPE=Release && cmake --build build -j

sudo cpupower frequency-set -g performance
setarch "$(uname -m)" -R taskset -c 3 ./build/fk_bench \
    --benchmark_repetitions=15 \
    --benchmark_enable_random_interleaving=true \
    --benchmark_display_aggregates_only=true \
    --benchmark_counters_tabular=true \
    --benchmark_out=fk_run.json --benchmark_out_format=json

# Compare the two implementations within the same binary, with a significance test
python3 tools/compare.py filters ./build/fk_bench BM_FK_Alloc BM_FK_Into
```

**Output**

The values below describe the *expected shape* of the results, not measured numbers. Absolute times depend on the CPU, libm, compiler, and allocator.

| Aspect | Expected observation |
| --- | --- |
| `BM_FK_Into` `allocs/iter` | 0 for every $N$ (confirms no allocation on the hot path) |
| `BM_FK_Alloc` `allocs/iter` | About $\log_2 N + 1$ for power-of-two $N$ with a doubling growth policy (for example 3 at $N=4$ and 8 at $N=128$). The exact count depends on the standard library's growth strategy. |
| Time versus $N$ | Both grow roughly linearly. The `_BigO` rows should fit `oN` with small `_RMS`. |
| Relative time | The allocating version is expected to be slower, with the gap largest at small $N$ where allocation cost is a large fraction of the work. The magnitude varies with the allocator and CPU. |
| Variance | `cv` rows should be small (low single-digit percent on a controlled machine). If not, revisit environment control before drawing conclusions. |

**Conclusion of the example:** the counters confirm *why* one variant differs (allocation count) rather than just *that* it differs, and the repetition statistics with a significance test show whether the difference is distinguishable from noise. Even so, this is a microbenchmark: it shows the cost of the function in a warm, isolated setting, and the deployed control loop must still be verified end to end.

### Regression Gating in CI

Run the benchmark binary on stable, dedicated hardware (ideally the target board), store JSON artifacts per commit, and compare against a baseline.

```python
#!/usr/bin/env python3
"""Fail if the median CPU time regresses beyond max(threshold, 3 x noise)."""
import json
import statistics as st
import sys

THRESHOLD = 0.10   # 10 percent: an engineering policy, tune per benchmark criticality

def load(path):
    with open(path) as f:
        data = json.load(f)
    if data["context"].get("library_build_type") == "debug":
        sys.exit("benchmark library was built in debug mode")
    runs = {}
    for b in data["benchmarks"]:
        if b.get("run_type") == "iteration":            # raw repetitions only
            runs.setdefault(b["run_name"], []).append(b["cpu_time"])
    return runs

def cv(xs):
    return st.stdev(xs) / st.mean(xs)

base, cand = load(sys.argv[1]), load(sys.argv[2])
failed = False
for name, c in sorted(cand.items()):
    b = base.get(name)
    if not b or len(b) < 5 or len(c) < 5:
        continue                                          # not enough data to judge
    mb, mc = st.median(b), st.median(c)
    delta = (mc - mb) / mb
    noise = max(cv(b), cv(c))
    if delta > max(THRESHOLD, 3 * noise):
        print(f"REGRESSION {name}: {delta:+.1%} (noise CV {noise:.1%})")
        failed = True
sys.exit(1 if failed else 0)
```

The `max(threshold, 3 x noise)` rule is a practical heuristic, not a statistical guarantee. Guidelines for CI:

- Generate the JSON with `--benchmark_display_aggregates_only=true` (not `--benchmark_report_aggregates_only`) so raw repetitions are present.
- Compare a baseline and a candidate built and run **on the same machine in the same job**, ideally interleaved, because absolute numbers drift across machines and days.
- Shared cloud runners are noisy. Use dedicated hardware, or gate on lower-noise metrics (instruction counts, allocation counters) and treat timing as advisory.
- Alert on trends, and require reproduction before blaming a commit for a marginal change.
- Re-baseline deliberately when hardware, compiler, or library versions change.

### Benchmarking on Microcontrollers (Without Google Benchmark)

On bare-metal Cortex-M targets, Google Benchmark is typically unavailable. The same methodology applies with a cycle counter, here the DWT cycle counter present on Cortex-M3/M4/M7 (not on M0):

```c
#include "core_cm4.h"   /* or the CMSIS header for your core */

static inline void cyccnt_init(void) {
    CoreDebug->DEMCR |= CoreDebug_DEMCR_TRCENA_Msk;
    DWT->CYCCNT = 0;
    DWT->CTRL  |= DWT_CTRL_CYCCNTENA_Msk;
}

uint32_t measure_cycles(void (*fn)(void)) {
    const uint32_t t0 = DWT->CYCCNT;
    fn();
    return DWT->CYCCNT - t0;            /* unsigned subtraction handles counter wrap */
}
```

Repeat the measurement many times, record min, median, and max (cache and flash wait-state effects make the first call different from later ones), and report cycles rather than seconds when the clock may change. Keep the measurement under the same interrupt and cache configuration as deployment.

### Common Pitfalls

- **Benchmarking a debug build** (library or code). Timings are meaningless for optimized deployment.
- **Unused results and constant inputs** that let the compiler delete or fold the work. Use `DoNotOptimize`, `ClobberMemory`, and runtime-generated inputs, and check the assembly when results seem too good.
- **Including setup in the timed region** (allocation, data generation, I/O, logging), or the reverse: excluding work that real use pays for.
- **Overusing `PauseTiming`/`ResumeTiming`** on sub-microsecond operations, where the pause overhead dominates.
- **Unrepresentative inputs**: constant data trains branch predictors, a single tiny size lives in L1, and uniform random data differs from real sensor structure.
- **Warm-cache optimism**: tight loops keep data hot. Deployed code may see cold caches and competing tasks.
- **Single runs and means only**: no variance estimate, no tail percentiles. A 2% difference with 5% noise is not a result.
- **Uncontrolled environment**: frequency scaling, turbo, thermal throttling, noisy neighbors, migration across cores.
- **Comparing across machines or build flags** without saying so, or changing several variables at once.
- **Misreading `Time` versus `CPU`** for multi-threaded, blocking, or I/O-bound code (use real time) and **forgetting `SetComplexityN`** when using `Complexity()`.
- **Assuming fixed iteration counts**: the library chooses them. Code before the loop runs multiple times.
- **Optimizing for the microbenchmark**: a change that wins in isolation can lose in the system (larger code size, extra cache pressure, lock contention). Confirm with a system-level measurement.
- **Treating tool output as universal**: counter semantics, flag names, and defaults differ between library versions and platforms.

### Troubleshooting Quick Reference

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Time near zero, independent of input size | Work eliminated or constant-folded | `DoNotOptimize`/`ClobberMemory`, runtime inputs, inspect assembly |
| High cv, bimodal results | Frequency changes, migration, SMT sibling activity | Fix clocks, pin core, disable SMT, isolate CPU |
| Results drift across repetitions | Thermal throttling or background load | Warm up to steady state, cool the device, interleave repetitions |
| Benchmark slower on first size, faster later | Cache or page-fault warm-up | Warm-up phase (`MinWarmUpTime` where available), prefault buffers |
| Complexity fit has a large RMS | Wrong model or cache-capacity cliffs | Try other models, restrict the size range, plot time per element |
| compare.py shows no p-values | Too few repetitions, or raw runs missing from the JSON | Use at least about 10 repetitions with `--benchmark_display_aggregates_only` |
| Multi-threaded numbers look wrong | CPU time used instead of real time | `->UseRealTime()` |
| Counters empty or missing | libpfm not built in, or no permission or VM | Rebuild with libpfm support, adjust `perf_event_paranoid`, test on bare metal |

**Key Points**

- A valid benchmark begins with a precise question and metric. The library automates timing, iteration counts, parameter sweeps, statistics, and output, but does not guarantee validity.
- Build in Release mode with production flags, and treat the library's warnings (debug build, CPU scaling, high load) as blocking problems.
- Prevent elimination with `DoNotOptimize` and `ClobberMemory`, use runtime-generated and representative inputs, and verify suspiciously fast results in the generated assembly.
- Iterations amortize timer overhead. Repetitions measure variance. Report median and coefficient of variation, use random interleaving for A/B comparisons, and test differences statistically (for example with `compare.py` and the Mann–Whitney U test) alongside an effect-size threshold.
- Sweep input sizes across cache levels, use `Complexity()` for empirical scaling, and use custom counters (items/s, bytes/s, allocations per iteration, percentiles) to explain results.
- Control the environment: fixed clocks, pinned and isolated cores, thermal steady state, and execution on the actual target hardware.
- Mean time hides deadline risk. Capture tail latency with per-iteration manual timing and complement microbenchmarks with system-level measurement.
- Archive JSON with context, and gate regressions in CI using same-machine, interleaved comparisons with noise-aware thresholds.

**Conclusion**

Benchmarking methodology turns performance claims into reproducible, falsifiable evidence. Google Benchmark supplies the machinery (adaptive iteration counts, argument sweeps, counters, repetition statistics, JSON output), while the engineer supplies the discipline: a clear question, a controlled environment, representative inputs, protection against compiler artifacts, statistical comparison, and awareness of what a microbenchmark can and cannot say about a deployed robotic system. Combined with profiling to find *why* code is slow and system-level tracing to confirm deadlines are met end to end, this practice supports trustworthy optimization and prevents silent performance regressions.

**Related Topics**

- CPU hardware performance counters and top-down microarchitecture analysis
- Sampling profilers and flame graphs (`perf`, Valgrind, VTune)
- Latency measurement and tracing in real-time Linux and ROS 2 (`ros2_tracing`, LTTng, `cyclictest`)
- Statistical analysis for performance data (confidence intervals, bootstrap, non-parametric tests)
- Cache and memory behavior optimization, including data layout and allocation strategies
- Worst-case execution time (WCET) analysis for real-time control software
- Continuous performance regression testing and dashboards
- GPU and accelerator benchmarking (CUDA events, Nsight tools) with manual timing
- Alternative benchmarking frameworks (Catch2 benchmarks, nanobench, Criterion for Rust)
- Compiler optimization controls, LTO, and PGO effects on measured performance
## C and C++ for Robotics


### Overview

C and C++ are the dominant implementation languages for robot control software, firmware, drivers, perception libraries, and middleware cores. They give direct hardware access, predictable resource use, mature real-time tooling, and zero-cost abstractions, and almost every robotics library of consequence either is written in them or exposes a C or C++ interface.

| Layer | Typical language | Reason |
| --- | --- | --- |
| Microcontroller firmware (motor drivers, IMUs, safety MCUs) | C, restricted C++ | Tiny footprint, direct register access, certified toolchains |
| Real-time controller (joint, whole-body, force control) | C++ | Determinism, templates for math, no garbage collector |
| Middleware and drivers (ROS 2 client libraries, fieldbus masters, DDS) | C and C++ | Performance, Linux kernel and system-call access |
| Perception and planning libraries (OpenCV, PCL, MoveIt, Drake, Pinocchio) | C++ | Numerical performance, SIMD, GPU interop |
| Scripting, orchestration, ML training | Python (bindings to C++) | Productivity, with C++ as the compute engine |

**Key Points**

- The language does not provide determinism by itself. Determinism comes from how the code uses it: no dynamic allocation, no blocking, bounded loops, and pre-faulted locked memory in the control path.
- The most valuable skill is knowing which language features have bounded, predictable cost and which do not.
- Undefined behavior (UB) is the main correctness risk. A single out-of-bounds write on a controller can become a physical hazard.
- Tooling (sanitizers, static analysis, coding standards, tests) is part of the language ecosystem and is not optional in safety-relevant systems.
- Behavior depends on compiler, standard library, libc, architecture, and kernel versions. Verify claims on the target hardware.

---

### Language Roles and Selection

| Aspect | C | C++ |
| --- | --- | --- |
| Abstraction | Functions, structs, function pointers | Classes, templates, concepts, lambdas, RAII |
| Resource management | Manual (`goto cleanup` idioms) | RAII, move semantics, smart pointers |
| Compile-time computation | Preprocessor, limited constants | `constexpr`, `consteval`, templates |
| Runtime overhead | Minimal | Minimal if exceptions, RTTI, and heap are controlled |
| ABI stability | Simple and stable | Fragile (name mangling, standard library ABI) |
| Certification and standards | MISRA C, CERT C, long-established | MISRA C++:2023, AUTOSAR-derived guidelines, CERT C++, C++ Core Guidelines [Unverified: confirm which edition your certifier accepts] |
| Typical risk | Memory errors, macro misuse | Hidden allocation, complex lifetimes, template bloat |

**Selection guidance**

- Use C where the target has a minimal toolchain or tiny memory, where a stable ABI is needed (plugin interfaces, vendor SDKs), or where a safety standard and tool qualification require it.
- Use C++ for control algorithms, kinematics, estimation, and anything that benefits from compile-time checking of units, sizes, and interfaces.
- A common hybrid is a C++ core with a narrow `extern "C"` boundary for interop and ABI stability.

**C and C++ are not one language**

Code that is valid C may be invalid or different in C++:

| Construct | C | C++ |
| --- | --- | --- |
| `void*` to `T*` | Implicit | Requires a cast |
| Union type punning | Permitted by the standard | Undefined behavior; use `std::memcpy` or `std::bit_cast` |
| Variable-length arrays | Optional since C11 | Not standard (compiler extension only) |
| Designated initializers | Any order | Must follow declaration order (C++20) |
| `sizeof('a')` | `sizeof(int)` | `1` |
| Empty `()` parameter list | Unspecified arguments (before C23) | No arguments |

---

### Modern C++ Feature Map

| Standard | Robotics-relevant additions |
| --- | --- |
| C++11 | Move semantics, `std::unique_ptr`/`shared_ptr`, `std::atomic`, `std::thread`, `std::chrono`, `constexpr`, lambdas, `enum class`, `noexcept`, `static_assert`, `override`/`final` |
| C++14 | Generic lambdas, relaxed `constexpr`, `std::make_unique`, digit separators |
| C++17 | `std::optional`, `std::variant`, `std::string_view`, `if constexpr`, structured bindings, `std::pmr` allocators, `std::byte`, aligned `new`, `[[nodiscard]]` |
| C++20 | Concepts, `std::span`, `std::bit_cast`, `std::jthread`/`std::stop_token`, `std::atomic_ref`, `std::numbers`, `consteval`/`constinit`, designated initializers, `std::endian`, ranges, coroutines |
| C++23 | `std::expected`, `std::mdspan`, `std::byteswap`, `std::unreachable`, `std::stacktrace`, `std::flat_map` |
| C++26 | Senders/receivers (`std::execution`), `std::inplace_vector`, contracts, static reflection [Unverified: final content and compiler support must be checked] |

Library and compiler support for each feature varies by vendor and version, so check the compiler's conformance table before depending on a feature in a deployed fleet. Vendor toolchains for MCUs often lag behind desktop compilers.

---

### Memory and Resource Management

#### Storage Duration and Where Data Lives

| Storage | Allocation cost | Real-time suitability | Notes |
| --- | --- | --- | --- |
| Static/global | None at runtime | Excellent | Beware static initialization order across translation units; prefer `constinit` or `constexpr` |
| Stack (automatic) | A pointer adjustment | Excellent when bounded | Stack depth must be bounded and pre-faulted; avoid large arrays and unbounded recursion |
| Heap (`malloc`, `new`) | Unbounded in the worst case | Poor in steady state | Locks, fragmentation, and page faults on growth |
| Pool or arena | Constant time | Excellent | Fixed-size blocks or a bump allocator over a pre-reserved buffer |

The standard design is a two-phase lifecycle. During initialization, allocate everything, lock and pre-fault memory, and warm up code paths. During steady state, the control path performs no allocation. (Memory locking pins pages in RAM with `mlockall` so they cannot be swapped out. Pre-faulting writes to every page so that no first-touch page fault occurs later.)

#### RAII

Resource Acquisition Is Initialization ties a resource's lifetime to an object's scope, so cleanup occurs on every exit path without manual calls.

**Example**

```cpp
#include <unistd.h>
#include <utility>

class UniqueFd {
 public:
  UniqueFd() noexcept = default;
  explicit UniqueFd(int fd) noexcept : fd_(fd) {}
  UniqueFd(const UniqueFd&) = delete;
  UniqueFd& operator=(const UniqueFd&) = delete;
  UniqueFd(UniqueFd&& o) noexcept : fd_(std::exchange(o.fd_, -1)) {}
  UniqueFd& operator=(UniqueFd&& o) noexcept {
    if (this != &o) {
      reset();
      fd_ = std::exchange(o.fd_, -1);
    }
    return *this;
  }
  ~UniqueFd() { reset(); }

  int get() const noexcept { return fd_; }
  explicit operator bool() const noexcept { return fd_ >= 0; }
  void reset() noexcept {
    if (fd_ >= 0) {
      ::close(fd_);
      fd_ = -1;
    }
  }

 private:
  int fd_ = -1;
};
```

The same pattern applies to mutex guards, motor-enable handles (enable on construction, disable on destruction), and hardware-bus transactions.

**Ownership guidance**

| Need | Use |
| --- | --- |
| Exclusive ownership | `std::unique_ptr` (or a value member) |
| Non-owning, non-null view | Reference or `T*` documented as non-owning |
| Non-owning contiguous range | `std::span<T>` |
| Shared lifetime across threads | `std::shared_ptr`, but avoid in real-time paths because reference counting uses atomics, and the final release may free memory |
| Optional value without heap | `std::optional<T>` |
| Error-or-value without exceptions | `std::expected<T, E>` (C++23) or an error-code struct |

#### Allocation-Free Containers and Allocators

`std::vector` with `reserve()` in initialization and no growth in steady state is acceptable. For stricter guarantees, use fixed-capacity containers (`std::array`, `std::inplace_vector` where available, or libraries such as ETL) or polymorphic allocators.

**Example:** per-cycle scratch memory from a pre-reserved buffer.

```cpp
#include <array>
#include <cstddef>
#include <memory_resource>
#include <vector>

alignas(std::max_align_t) static std::byte g_scratch[64 * 1024];

void control_cycle(std::pmr::monotonic_buffer_resource& arena) {
  std::pmr::vector<double> residuals{&arena};
  residuals.reserve(256);            // served from g_scratch, no heap use
  // ... fill and use residuals ...
  arena.release();                   // reset the bump pointer for the next cycle
}

int main() {
  // null_memory_resource as upstream: exceeding the buffer throws std::bad_alloc
  // instead of silently falling back to the heap.
  std::pmr::monotonic_buffer_resource arena{g_scratch, sizeof(g_scratch),
                                            std::pmr::null_memory_resource()};
  for (int i = 0; i < 1000; ++i) control_cycle(arena);
}
```

Exceeding the buffer fails loudly and deterministically, which is preferable to a hidden heap call. The failure path itself must be handled (see exceptions below).

#### Layout and Initialization Hygiene

- Initialize every member (`= {}` or `= 0`). Reading uninitialized memory is UB for most types and a classic source of non-reproducible control behavior.
- Use `std::array` and `std::span` with bounds-checked access (`.at()`) in non-critical paths and `[]` with assertions or sanitizers in critical paths.
- Prefer `enum class` over unscoped enums, and `static_assert` on sizes, alignment, and layout of anything crossing a hardware or network boundary.

---

### Real-Time-Safe C++ Subset

Real-time code is a deliberate subset of the language. The criteria are bounded worst-case execution time (WCET), no blocking on unbounded resources, and no hidden system calls.

| Feature | Status in the control path | Rationale and alternative |
| --- | --- | --- |
| Stack objects, `std::array`, PODs | Safe | Constant cost |
| `new`/`delete`, `malloc`/`free` | Avoid | Locks, fragmentation, page faults. Use pools or `std::pmr` over a pre-faulted buffer |
| `std::vector` growth, `push_back` beyond capacity | Avoid | Reallocation. Use `reserve()` at init or fixed capacity |
| `std::string`, `std::stringstream`, `iostream` | Avoid | Allocation, locale, locks. Use fixed buffers and `std::to_chars` |
| `std::map`, `std::list`, `std::unordered_map` | Avoid | Node allocation and unpredictable rehashing |
| Exceptions (`throw`) | Avoid | Throw cost is non-deterministic, and the first throw may touch unwind tables and fault pages in. Use `std::expected` or error codes. Compile RT units with `-fno-exceptions` where possible |
| RTTI, `dynamic_cast` | Avoid in hot loops | Cost varies with hierarchy depth. Prefer `std::variant` or virtual functions |
| Virtual function calls | Acceptable | Small bounded cost (indirect call), but blocks inlining. Avoid in tight inner loops |
| `std::function` | Avoid for large captures | May heap-allocate. Use templates, function pointers, or a fixed-size delegate type |
| `std::mutex`, `std::condition_variable` | Use with care | Standard mutexes do not guarantee priority inheritance (see below). Prefer lock-free handoff |
| `std::shared_ptr` copies | Avoid | Atomic reference count contention |
| `std::atomic<T>` with lock-free types | Safe | Verify `is_always_lock_free` for the type |
| `std::chrono::steady_clock::now()` | Generally safe | On Linux it typically resolves through the vDSO, so no system call [behavior varies by platform] |
| File and network I/O, `printf` | Avoid | Blocking, variable latency. Hand data to a non-real-time thread |
| `std::thread` creation | Initialization only | Thread creation allocates stacks and takes locks |
| Recursion | Avoid | Unbounded stack growth |
| Loops with data-dependent bounds | Bound explicitly | WCET analysis requires a known maximum iteration count |

**Compile-time enforcement:** `[[nodiscard]]` on status-returning functions, `noexcept` on real-time entry points (an escaping exception then calls `std::terminate`, which is deterministic and visible), `-Wall -Wextra -Wconversion -Wshadow`, and a link-time check that forbids `operator new` in RT libraries (a custom `operator new` that aborts or asserts in debug builds).

---

### Concurrency and Scheduling

#### Thread Setup

A control thread typically needs `SCHED_FIFO`, CPU affinity, a fixed stack size, and pre-faulted memory, all set before entering the loop.

**Example**

```cpp
#include <pthread.h>
#include <sched.h>

// Returns 0 on success, otherwise an errno-style code.
int start_rt_thread(pthread_t& th, void* (*fn)(void*), void* arg,
                    int priority, int cpu) {
  pthread_attr_t attr;
  int rc = pthread_attr_init(&attr);
  if (rc != 0) return rc;

  sched_param sp{};
  sp.sched_priority = priority;
  cpu_set_t cpus;
  CPU_ZERO(&cpus);
  CPU_SET(cpu, &cpus);

  // Without EXPLICIT_SCHED the new thread inherits the creator's policy
  // and silently ignores the attributes set below.
  (rc = pthread_attr_setinheritsched(&attr, PTHREAD_EXPLICIT_SCHED)) == 0 &&
  (rc = pthread_attr_setschedpolicy(&attr, SCHED_FIFO)) == 0 &&
  (rc = pthread_attr_setschedparam(&attr, &sp)) == 0 &&
  (rc = pthread_attr_setaffinity_np(&attr, sizeof(cpus), &cpus)) == 0 &&
  (rc = pthread_attr_setstacksize(&attr, 1u << 20)) == 0 &&
  (rc = pthread_create(&th, &attr, fn, arg)) == 0;

  pthread_attr_destroy(&attr);
  return rc;
}
```

This needs sufficient privilege (`CAP_SYS_NICE` or an appropriate `RLIMIT_RTPRIO`). Without it, `pthread_create` fails with `EPERM`.

#### Periodic Loop with Overrun Detection

```cpp
#include <cerrno>
#include <cstdint>
#include <ctime>

inline std::int64_t now_ns() noexcept {
  timespec t;
  clock_gettime(CLOCK_MONOTONIC, &t);
  return std::int64_t{t.tv_sec} * 1'000'000'000 + t.tv_nsec;
}

class PeriodicTimer {
 public:
  explicit PeriodicTimer(std::int64_t period_ns) noexcept
      : period_(period_ns), next_(now_ns() + period_ns) {}

  // Sleeps until the next release time. Returns the number of whole periods
  // skipped because the previous cycle overran (0 means on time).
  std::int64_t wait() noexcept {
    const timespec ts{static_cast<time_t>(next_ / 1'000'000'000),
                      static_cast<long>(next_ % 1'000'000'000)};
    while (clock_nanosleep(CLOCK_MONOTONIC, TIMER_ABSTIME, &ts, nullptr) == EINTR) {}

    next_ += period_;
    const std::int64_t now = now_ns();
    std::int64_t missed = 0;
    if (now >= next_) {                       // woke after the following release
      missed = (now - next_) / period_ + 1;
      next_ += missed * period_;              // re-align to the next future release
    }
    return missed;
  }

 private:
  std::int64_t period_;
  std::int64_t next_;
};
```

Absolute-time sleeps (`TIMER_ABSTIME`) prevent drift, since relative sleeps accumulate the execution time of every cycle. The overrun counter should feed telemetry and, above a threshold, a safe-state transition.

#### Lock-Free Single-Producer Single-Consumer Queue

A wait-free SPSC ring buffer hands data between a real-time thread and a non-real-time thread (commands in, telemetry out) without locks. The producer owns `head_`, the consumer owns `tail_`, and release/acquire ordering publishes the element data.

**Example**

```cpp
#include <array>
#include <atomic>
#include <cstddef>
#include <type_traits>

template <typename T, std::size_t N>
class SpscQueue {
  static_assert((N & (N - 1)) == 0 && N > 1, "N must be a power of two");
  static_assert(std::is_trivially_copyable_v<T>, "T must be trivially copyable");

 public:
  bool try_push(const T& v) noexcept {             // producer thread only
    const std::size_t h = head_.load(std::memory_order_relaxed);
    const std::size_t t = tail_.load(std::memory_order_acquire);
    if (h - t == N) return false;                   // full
    buf_[h & (N - 1)] = v;
    head_.store(h + 1, std::memory_order_release);  // publish element
    return true;
  }

  bool try_pop(T& out) noexcept {                   // consumer thread only
    const std::size_t t = tail_.load(std::memory_order_relaxed);
    const std::size_t h = head_.load(std::memory_order_acquire);
    if (h == t) return false;                       // empty
    out = buf_[t & (N - 1)];
    tail_.store(t + 1, std::memory_order_release);  // free slot
    return true;
  }

 private:
  // Separate cache lines avoid false sharing between producer and consumer.
  alignas(64) std::atomic<std::size_t> head_{0};
  alignas(64) std::atomic<std::size_t> tail_{0};
  alignas(64) std::array<T, N> buf_{};
};
```

Indices grow monotonically and rely on unsigned wraparound (well-defined), so `h - t` is correct across wrap. The constant 64 assumes a 64-byte cache line. Where available, `std::hardware_destructive_interference_size` can replace it.

#### Priority Inversion and Mutexes

Priority inversion occurs when a high-priority task waits for a lock held by a low-priority task that is preempted by a medium-priority task. The remedy on POSIX is the priority-inheritance protocol on the mutex:

```cpp
pthread_mutexattr_t a;
pthread_mutexattr_init(&a);
pthread_mutexattr_setprotocol(&a, PTHREAD_PRIO_INHERIT);
pthread_mutex_init(&m, &a);
pthread_mutexattr_destroy(&a);
```

`std::mutex` does not expose this attribute, and on glibc it is not guaranteed to use priority inheritance. Where locks are unavoidable between real-time and non-real-time threads, use a `PTHREAD_PRIO_INHERIT` mutex or a lock-free structure, and keep critical sections tiny and allocation-free.

#### Memory Ordering

| Order | Use |
| --- | --- |
| `memory_order_relaxed` | Counters, flags that need atomicity but not ordering |
| `memory_order_acquire` / `release` | Publishing data from one thread to another (as in the queue above) |
| `memory_order_seq_cst` | Default. Simplest to reason about. Use unless profiling and proof justify weaker orders |

Run `ThreadSanitizer` on every concurrent component. Weak-memory architectures (Arm) expose ordering bugs that x86 hides, so test on the target architecture.

#### Schedulability

Rate-monotonic scheduling assigns fixed priorities by period (shorter period, higher priority). For $n$ periodic tasks with worst-case execution time $C_i$ and period $T_i$, a sufficient (not necessary) utilization bound is:

$$U = \sum_{i=1}^{n} \frac{C_i}{T_i} \le n\left(2^{1/n} - 1\right)$$

The bound tends to $\ln 2 \approx 0.693$ as $n$ grows.

**Example:** three tasks.

| Task | $C_i$ | $T_i$ | $C_i/T_i$ |
| --- | --- | --- | --- |
| Joint control, 1 kHz | 0.2 ms | 1 ms | 0.200 |
| State estimator, 500 Hz | 0.5 ms | 2 ms | 0.250 |
| Planner interface, 100 Hz | 1.5 ms | 10 ms | 0.150 |

$U = 0.600$ and the bound for $n = 3$ is $3(2^{1/3} - 1) \approx 0.780$, so the set is schedulable on a single core under this test. Real systems add interrupt time, kernel overhead, cache effects, and blocking terms, so measure WCET empirically under load and keep margin.

---

### Real-Time and Non-Real-Time Partitioning

```mermaid
flowchart LR
    subgraph NRT["Non-real-time domain: default scheduler"]
        A["ROS 2 nodes, planners, perception"]
        B["Logging, diagnostics, UI, networking"]
    end
    subgraph RT["Real-time domain: SCHED_FIFO, pinned cores, locked memory"]
        C["Control loop thread"]
        D["Hardware interface: read and write"]
    end
    A -- "commands via lock-free SPSC queue" --> C
    C -- "telemetry via lock-free SPSC queue" --> B
    C --> D
    D <--> E["Drives, sensors, fieldbus"]
    F["Watchdog and safe-state logic"] -. "monitors heartbeat" .-> C
```

Design rules for this architecture:

- The real-time domain never waits on the non-real-time domain. Missing or stale commands lead to a defined fallback (hold position, ramp down, safe stop).
- Data crossing the boundary is trivially copyable and versioned, and every message carries a timestamp or sequence number so staleness can be detected.
- A watchdog independent of the control thread (a separate thread, process, or hardware watchdog) detects overruns and stalls and forces a safe state.

---

### Numerics and Floating Point

#### Precision and Determinism

- Machine epsilon is $2^{-23} \approx 1.19 \times 10^{-7}$ for `float` and $2^{-52} \approx 2.22 \times 10^{-16}$ for `double`. Single precision can be sufficient for onboard control on some hardware, but accumulation (integrators, odometry, long trajectories) loses precision quickly, so accumulate in `double`.
- Results may differ across compilers, optimization levels, and architectures because of fused multiply-add contraction, instruction selection, and vectorization order. Bit-exact reproducibility across platforms requires deliberate flags and testing.
- `-ffast-math` permits reassociation and assumes no NaN or infinity. It can silently break `std::isnan`/`std::isfinite` checks. Avoid it in safety-relevant code, or enable only the specific sub-flags that have been validated.
- Check inputs with `std::isfinite` at trust boundaries (sensor drivers, network messages) so one NaN does not propagate through an estimator or into an actuator command.

#### Denormals

Subnormal floating-point values can be many times slower to process on some CPUs [Inference: magnitude depends on microarchitecture], producing latency spikes when filter states decay toward zero. A common mitigation is flush-to-zero/denormals-are-zero mode, which is per-thread state and deviates from strict IEEE 754 behavior:

```cpp
#if defined(__SSE__)
#include <pmmintrin.h>
#include <xmmintrin.h>
inline void enable_flush_denormals() noexcept {   // call inside each RT thread
  _MM_SET_FLUSH_ZERO_MODE(_MM_FLUSH_ZERO_ON);
  _MM_SET_DENORMALS_ZERO_MODE(_MM_DENORMALS_ZERO_ON);
}
#endif
```

On Arm, the equivalent is the flush-to-zero bit in the floating-point control register.

#### Angles, Rotations, and Time

- Wrap angles with `std::remainder(a, 2.0 * std::numbers::pi)`, which returns a result in $[-\pi, \pi]$ and avoids the discontinuities of `fmod`-based wrapping.
- Renormalize quaternions periodically, because drift in the norm accumulates over repeated multiplication.
- Use a monotonic clock for control timing and keep a clearly separated wall-clock or synchronized timeline (for example PTP-disciplined time) for logging and multi-machine correlation.

#### Discrete PID Controller

For sample period $T_s$, error $e_k = r_k - y_k$ (setpoint minus measurement), the positional PID with derivative on measurement is:

$$u_k = K_p\, e_k + K_i\, T_s \sum_{j=0}^{k} e_j - K_d\, \frac{y_k - y_{k-1}}{T_s}$$

Derivative on measurement avoids a spike when the setpoint steps. Conditional integration provides anti-windup: the integrator is frozen when the output is saturated and the error would push it further into saturation.

**Example**

```cpp
#include <algorithm>

struct PidGains {
  double kp = 0.0;
  double ki = 0.0;
  double kd = 0.0;
  double out_min = -1.0;
  double out_max = 1.0;
  double d_filter_alpha = 1.0;   // 1.0 = unfiltered, smaller = stronger smoothing
};

class Pid {
 public:
  explicit Pid(const PidGains& g) noexcept : g_(g) {}

  void reset(double measurement) noexcept {
    integ_ = 0.0;
    d_filt_ = 0.0;
    prev_meas_ = measurement;     // avoids a derivative kick on the first sample
    last_out_ = 0.0;
  }

  double update(double setpoint, double measurement, double dt) noexcept {
    if (!(dt > 0.0)) return last_out_;               // also rejects NaN

    const double e = setpoint - measurement;
    const double d_raw = -(measurement - prev_meas_) / dt;
    d_filt_ += g_.d_filter_alpha * (d_raw - d_filt_);

    const double integ_candidate = integ_ + g_.ki * e * dt;
    const double u_unsat = g_.kp * e + integ_candidate + g_.kd * d_filt_;
    const double u = std::clamp(u_unsat, g_.out_min, g_.out_max);

    const bool pushing_high = (u_unsat > g_.out_max) && (e > 0.0);
    const bool pushing_low = (u_unsat < g_.out_min) && (e < 0.0);
    if (!pushing_high && !pushing_low) integ_ = integ_candidate;

    prev_meas_ = measurement;
    last_out_ = u;
    return u;
  }

 private:
  PidGains g_;
  double integ_ = 0.0;
  double d_filt_ = 0.0;
  double prev_meas_ = 0.0;
  double last_out_ = 0.0;
};
```

The class holds only value members, performs no allocation, and is `noexcept`, which makes it suitable for the control path.

#### Linear Algebra with Eigen

Eigen is the de facto C++ linear algebra library in robotics. Fixed-size types (`Eigen::Vector3d`, `Eigen::Matrix<double, 6, 6>`) live on the stack and are fully unrolled, while dynamic-size types allocate.

- Prefer fixed-size matrices for kinematics, and pre-size dynamic matrices at initialization.
- For dynamic matrices in a real-time loop, use `.noalias()`, operate in-place on pre-sized storage, and avoid expression temporaries that allocate.
- Define `EIGEN_RUNTIME_NO_MALLOC` and call `Eigen::internal::set_is_malloc_allowed(false)` in tests to make accidental allocation assert.
- Since C++17, over-aligned types are handled by aligned `new`. In older standards, classes holding fixed-size vectorizable Eigen members need Eigen's aligned-allocator macros.

**Example:** forward kinematics, Jacobian, and damped least-squares for a planar two-link arm.

```cpp
#include <Eigen/Dense>
#include <cmath>
#include <iostream>
#include <numbers>

Eigen::Vector2d fk(const Eigen::Vector2d& q, double l1, double l2) {
  return {l1 * std::cos(q[0]) + l2 * std::cos(q[0] + q[1]),
          l1 * std::sin(q[0]) + l2 * std::sin(q[0] + q[1])};
}

Eigen::Matrix2d jacobian(const Eigen::Vector2d& q, double l1, double l2) {
  const double s1 = std::sin(q[0]), c1 = std::cos(q[0]);
  const double s12 = std::sin(q[0] + q[1]), c12 = std::cos(q[0] + q[1]);
  Eigen::Matrix2d J;
  J << -l1 * s1 - l2 * s12, -l2 * s12,
        l1 * c1 + l2 * c12,  l2 * c12;
  return J;
}

// Damped least squares: dq = J^T (J J^T + lambda^2 I)^{-1} v
Eigen::Vector2d dls_step(const Eigen::Matrix2d& J, const Eigen::Vector2d& v, double lambda) {
  const Eigen::Matrix2d A = J * J.transpose() + lambda * lambda * Eigen::Matrix2d::Identity();
  return J.transpose() * A.ldlt().solve(v);
}

int main() {
  const Eigen::Vector2d q(0.0, std::numbers::pi / 2.0);
  const Eigen::Matrix2d J = jacobian(q, 1.0, 1.0);
  std::cout << "tip = " << fk(q, 1.0, 1.0).transpose() << "\n"
            << "J =\n" << J << "\n"
            << "det(J) = " << J.determinant() << "\n"
            << "dq = " << dls_step(J, {0.0, 0.1}, 0.05).transpose() << "\n";
}
```

The damped formulation remains well-conditioned near singularities, where $\det(J) \to 0$ and the plain inverse diverges. The damping factor $\lambda$ trades tracking accuracy for bounded joint velocities.

**Output**

Illustrative. Values near zero appear as rounding noise such as `6.12323e-17` because $\cos(\pi/2)$ is not exactly zero in binary floating point:

```text
tip = 1 1
J =
          -1           -1
           1  6.12323e-17
det(J) = 1
dq = (values depend on lambda)
```

---

### Type Safety and Units

A large class of robotics bugs comes from unit and frame confusion: degrees versus radians, meters versus millimeters, base-frame versus tool-frame vectors. C++ can turn many of these into compile errors at zero runtime cost.

**Example:** strong types and `std::chrono`.

```cpp
#include <chrono>

template <typename Tag>
struct Quantity {
  double value;
  constexpr explicit Quantity(double v) noexcept : value(v) {}
};

struct RadiansTag {};
struct RadPerSecTag {};
using Radians = Quantity<RadiansTag>;
using RadPerSec = Quantity<RadPerSecTag>;

constexpr Radians operator""_rad(long double v) noexcept {
  return Radians(static_cast<double>(v));
}

// Integrating velocity over a typed duration: the compiler rejects raw doubles.
constexpr Radians integrate(RadPerSec w, std::chrono::duration<double> dt) noexcept {
  return Radians(w.value * dt.count());
}

// Radians a = RadPerSec(1.0);   // error: no implicit conversion between quantities
// auto a = integrate(RadPerSec(2.0), std::chrono::milliseconds(10));   // OK, 0.02 rad
```

For full dimensional analysis (products and quotients of units), use a units library such as mp-units or Boost.Units. Frame-tagged types (`Vector3<BaseFrame>` versus `Vector3<ToolFrame>`) extend the same idea to coordinate frames.

**Other type-safety tools**

- `concepts` constrain template parameters with readable errors.
- `[[nodiscard]]` on error-returning functions prevents ignored failures.
- `enum class` and `std::variant` model modes and messages with exhaustive handling.
- `-Wconversion -Wsign-conversion` catch narrowing between `float`, `double`, and integer types.

---

### Hardware Access

#### Memory-Mapped Registers

Peripherals appear as addresses. `volatile` tells the compiler that every access has an observable side effect and must not be elided or reordered relative to other volatile accesses.

**Example:** register block overlay (layout and address are device-specific; consult the reference manual).

```cpp
#include <cstddef>
#include <cstdint>

struct GpioRegs {
  volatile std::uint32_t MODER;    // 0x00
  volatile std::uint32_t OTYPER;   // 0x04
  volatile std::uint32_t OSPEEDR;  // 0x08
  volatile std::uint32_t PUPDR;    // 0x0C
  volatile std::uint32_t IDR;      // 0x10
  volatile std::uint32_t ODR;      // 0x14
  volatile std::uint32_t BSRR;     // 0x18
};
static_assert(offsetof(GpioRegs, ODR) == 0x14, "register layout mismatch");

inline GpioRegs& gpio_a() noexcept {
  return *reinterpret_cast<GpioRegs*>(0x40020000u);   // illustrative base address
}

inline void set_pin(unsigned n) noexcept { gpio_a().BSRR = 1u << n; }
inline void clear_pin(unsigned n) noexcept { gpio_a().BSRR = 1u << (n + 16u); }
```

Notes:

- `volatile` does not provide atomicity or inter-thread ordering. Use `std::atomic` for shared variables and explicit memory barriers or device-specific barriers for hardware ordering.
- Bit-fields have implementation-defined layout, so prefer masks and shifts for registers and wire formats.
- Wrap register access in a thin hardware abstraction layer so the same control code can run on simulation, test doubles, and real hardware.

#### Wire Formats and Endianness

Do not overlay `#pragma pack` structs on network or bus buffers. Packed structs cause unaligned access, and some architectures fault or run slowly on it. Instead, read and write fields explicitly:

```cpp
#include <bit>
#include <cstddef>
#include <cstdint>

inline std::uint16_t load_le16(const std::byte* p) noexcept {
  return static_cast<std::uint16_t>(std::to_integer<unsigned>(p[0]) |
                                    (std::to_integer<unsigned>(p[1]) << 8));
}

inline std::uint32_t load_le32(const std::byte* p) noexcept {
  return std::to_integer<std::uint32_t>(p[0]) |
         (std::to_integer<std::uint32_t>(p[1]) << 8) |
         (std::to_integer<std::uint32_t>(p[2]) << 16) |
         (std::to_integer<std::uint32_t>(p[3]) << 24);
}

inline float load_le_float(const std::byte* p) noexcept {
  return std::bit_cast<float>(load_le32(p));   // defined type punning (C++20)
}
```

`std::bit_cast` and `std::memcpy` are the standards-compliant way to reinterpret bytes. Pointer casts between unrelated types violate strict aliasing and can be miscompiled.

#### Linux Device Interfaces

SocketCAN, SPI (`spidev`), I2C (`i2c-dev`), serial (termios), and UIO/VFIO are reached through file descriptors and `ioctl`. Open and configure them during initialization, and keep the steady-state path to non-blocking reads and writes of fixed-size buffers.

**Example:** SocketCAN setup using the RAII wrapper and `std::expected` (C++23).

```cpp
#include <cerrno>
#include <cstring>
#include <expected>
#include <linux/can.h>
#include <linux/can/raw.h>
#include <net/if.h>
#include <sys/ioctl.h>
#include <sys/socket.h>
#include <system_error>
// UniqueFd as defined in the RAII section

std::expected<UniqueFd, std::error_code> open_can(const char* ifname) {
  UniqueFd s{::socket(PF_CAN, SOCK_RAW, CAN_RAW)};
  if (!s) return std::unexpected(std::error_code(errno, std::generic_category()));

  ifreq ifr{};
  std::strncpy(ifr.ifr_name, ifname, IFNAMSIZ - 1);
  if (::ioctl(s.get(), SIOCGIFINDEX, &ifr) < 0)
    return std::unexpected(std::error_code(errno, std::generic_category()));

  sockaddr_can addr{};
  addr.can_family = AF_CAN;
  addr.can_ifindex = ifr.ifr_ifindex;
  if (::bind(s.get(), reinterpret_cast<const sockaddr*>(&addr), sizeof(addr)) < 0)
    return std::unexpected(std::error_code(errno, std::generic_category()));

  return s;   // implicit move into std::expected (C++20 or later)
}

// Steady state: non-blocking read of one frame into a caller-provided buffer.
inline bool read_frame(int fd, can_frame& f) noexcept {
  return ::read(fd, &f, sizeof(f)) == static_cast<ssize_t>(sizeof(f));
}
```

Pass `SOCK_NONBLOCK` or set `O_NONBLOCK` before entering the real-time loop so `read` never blocks.

---

### Embedded Firmware

Firmware for motor controllers, sensor hubs, and safety MCUs usually runs bare metal or on an RTOS (FreeRTOS, Zephyr, ThreadX, or vendor kernels).

#### Image and Memory Layout

(svg_diagram) The diagram shows a typical Cortex-M style layout, where addresses increase downward.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 360" width="100%" role="img" aria-label="Firmware image and RAM layout (svg_diagram)">
<text x="10" y="22" font-family="sans-serif" font-size="14" font-weight="bold" fill="currentColor">Firmware Image and RAM Layout (svg_diagram)</text>
<text x="40" y="46" font-family="sans-serif" font-size="12" font-weight="bold" fill="currentColor">Flash (non-volatile)</text>
<rect x="40" y="54" width="220" height="30" fill="#4C9BE8" fill-opacity="0.75" stroke="currentColor" />
<text x="50" y="74" font-family="sans-serif" font-size="12" fill="currentColor">.isr_vector (vector table)</text>
<rect x="40" y="84" width="220" height="90" fill="#6CC070" fill-opacity="0.75" stroke="currentColor" />
<text x="50" y="104" font-family="sans-serif" font-size="12" fill="currentColor">.text (code)</text>
<rect x="40" y="174" width="220" height="50" fill="#E8B84C" fill-opacity="0.75" stroke="currentColor" />
<text x="50" y="194" font-family="sans-serif" font-size="12" fill="currentColor">.rodata (constants)</text>
<rect x="40" y="224" width="220" height="50" fill="#E8804C" fill-opacity="0.75" stroke="currentColor" />
<text x="50" y="244" font-family="sans-serif" font-size="12" fill="currentColor">.data load image</text>
<text x="50" y="262" font-family="sans-serif" font-size="11" fill="currentColor">(initial values of globals)</text>
<text x="380" y="46" font-family="sans-serif" font-size="12" font-weight="bold" fill="currentColor">RAM (volatile)</text>
<rect x="380" y="54" width="220" height="50" fill="#E8804C" fill-opacity="0.75" stroke="currentColor" />
<text x="390" y="74" font-family="sans-serif" font-size="12" fill="currentColor">.data (initialized globals)</text>
<rect x="380" y="104" width="220" height="50" fill="#B58CE0" fill-opacity="0.75" stroke="currentColor" />
<text x="390" y="124" font-family="sans-serif" font-size="12" fill="currentColor">.bss (zeroed at startup)</text>
<rect x="380" y="154" width="220" height="60" fill="#4C9BE8" fill-opacity="0.45" stroke="currentColor" />
<text x="390" y="174" font-family="sans-serif" font-size="12" fill="currentColor">heap (grows to higher addresses)</text>
<text x="390" y="192" font-family="sans-serif" font-size="11" fill="currentColor">avoid or disable in steady state</text>
<rect x="380" y="214" width="220" height="50" fill="none" stroke="currentColor" stroke-dasharray="5,4" />
<text x="390" y="243" font-family="sans-serif" font-size="12" fill="currentColor">unused (watch the margin)</text>
<rect x="380" y="264" width="220" height="60" fill="#D9534F" fill-opacity="0.6" stroke="currentColor" />
<text x="390" y="284" font-family="sans-serif" font-size="12" fill="currentColor">stack (grows to lower addresses)</text>
<text x="390" y="302" font-family="sans-serif" font-size="11" fill="currentColor">high-water mark must be measured</text>
<path d="M260,250 C320,250 320,79 380,79" fill="none" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<text x="268" y="168" font-family="sans-serif" font-size="11" fill="currentColor">startup copy</text>
<text x="40" y="350" font-family="sans-serif" font-size="10" fill="currentColor">Schematic only; actual section names and order depend on the linker script and toolchain.</text>
</svg>

At reset, startup code copies the `.data` load image from flash to RAM, zeroes `.bss`, runs global constructors, and then calls `main`. Heap and stack growing toward each other is the classic overflow hazard. Reserve fixed regions in the linker script, add stack canaries or a memory protection unit (MPU) guard region, and measure stack high-water marks under worst-case load.

#### Embedded C++ Practices

| Practice | Detail |
| --- | --- |
| Disable costly features | `-fno-exceptions -fno-rtti`, and `-fno-threadsafe-statics` where function-local statics are not used from multiple contexts |
| Control code size | `-Os` or `-O2` with `-ffunction-sections -fdata-sections -Wl,--gc-sections`, plus LTO, with map-file review |
| Avoid the heap | Static allocation, pools, `std::array`, ETL-style containers |
| Interrupt handlers | Short, non-blocking, no allocation, no logging. They set flags or push to an SPSC queue and defer work to a task |
| Shared state with ISRs | `std::atomic` (check `is_always_lock_free`) or critical sections that briefly disable interrupts. `volatile` alone is not sufficient |
| Startup order | Avoid global objects with non-trivial constructors that depend on other globals. Prefer `constinit`/`constexpr` and explicit `init()` calls |
| Standards | MISRA C or C++ rules, enforced by a static analyzer in CI, with documented deviations |
| Over-the-air updates | Dual-bank images, signed firmware, bootloader with rollback, and a watchdog that resets on failed boot |

**Example:** ISR producing into the SPSC queue defined earlier.

```cpp
struct AdcSample { std::uint32_t timestamp; std::uint16_t raw[4]; };
static SpscQueue<AdcSample, 64> g_adc_queue;

extern "C" void DMA1_Stream0_IRQHandler(void) {      // name is device-specific
  AdcSample s{};
  s.timestamp = read_cycle_counter();                // hypothetical helper
  copy_adc_dma_buffer(s.raw);                        // hypothetical helper
  (void)g_adc_queue.try_push(s);                     // drop on overflow; count drops elsewhere
  clear_dma_irq_flag();                              // hypothetical helper
}
```

`extern "C"` prevents name mangling so the vector table can reference the handler symbol. The queue is correct here because the ISR is the single producer and the main loop or task is the single consumer.

---

### Software Architecture Patterns

#### Hardware Abstraction Layer with Compile-Time Polymorphism

Virtual interfaces are acceptable at coarse granularity. For hot paths, concepts give static polymorphism without indirect calls, and a test double satisfies the same concept as the real driver.

**Example**

```cpp
#include <concepts>
#include <utility>

template <typename M>
concept MotorDriver = requires(M m, double torque_nm) {
  { m.set_torque(torque_nm) } noexcept -> std::same_as<void>;
  { std::as_const(m).position() } noexcept -> std::convertible_to<double>;
};

template <MotorDriver M>
class JointController {
 public:
  JointController(M& motor, const PidGains& gains) noexcept : motor_(motor), pid_(gains) {}

  void step(double target_pos, double dt) noexcept {
    const double u = pid_.update(target_pos, motor_.position(), dt);
    motor_.set_torque(u);
  }

 private:
  M& motor_;
  Pid pid_;
};

struct SimMotor {                         // satisfies MotorDriver, used in unit tests
  double pos = 0.0, torque = 0.0;
  void set_torque(double t) noexcept { torque = t; }
  double position() const noexcept { return pos; }
};
```

The same `JointController` compiles against a real EtherCAT or CAN driver in production and `SimMotor` in tests. Concepts produce a clear error if a driver is missing a method.

#### State Machines with `std::variant`

Robot modes (idle, homing, running, fault) are naturally a closed set of states and events. `std::variant` stores the current state inline with no heap use, and `std::visit` with an overload set makes transitions explicit.

**Example**

```cpp
#include <variant>

struct Idle {};
struct Homing { double progress = 0.0; };
struct Running {};
struct Fault { int code = 0; };
using State = std::variant<Idle, Homing, Running, Fault>;

struct StartCmd {};
struct HomeDone {};
struct FaultEvent { int code = 0; };
struct Reset {};
using Event = std::variant<StartCmd, HomeDone, FaultEvent, Reset>;

template <class... Ts> struct overloaded : Ts... { using Ts::operator()...; };
template <class... Ts> overloaded(Ts...) -> overloaded<Ts...>;

State on_event(const State& s, const Event& e) {
  return std::visit(overloaded{
      [](const Idle&, const StartCmd&) -> State { return Homing{0.0}; },
      [](const Homing&, const HomeDone&) -> State { return Running{}; },
      [](const Fault&, const Reset&) -> State { return Idle{}; },
      [](const auto&, const FaultEvent& f) -> State { return Fault{f.code}; },
      [](const auto& cur, const auto&) -> State { return cur; }   // ignore other events
  }, s, e);
}
```

Overload resolution selects the most specific lambda: non-template overloads beat the generic ones, and the `FaultEvent` overload beats the catch-all. All alternatives are trivially copyable here, so `std::visit` cannot hit the valueless-by-exception state.

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Homing: StartCmd
    Homing --> Running: HomeDone
    Idle --> Fault: FaultEvent
    Homing --> Fault: FaultEvent
    Running --> Fault: FaultEvent
    Fault --> Idle: Reset
```

For safety-relevant machines, make fault entry reachable from every state, make the fault state's outputs deterministic (torque off, brakes engaged), and test every transition, including invalid event and state combinations.

#### Other Patterns

| Pattern | Use | C++ mechanism |
| --- | --- | --- |
| Component and plugin architecture | Swappable controllers, planners, drivers | Abstract interfaces plus a registry, with `pluginlib` in ROS or `dlopen` |
| Publish/subscribe | Decoupled data flow | Middleware topics, or in-process lock-free queues |
| Pipeline of filters | Sensor processing | Templates or ranges, with per-stage fixed buffers |
| Policy-based design | Compile-time selection of algorithms | Template parameters and concepts |
| Type erasure | Heterogeneous callable storage without `std::function` allocation | Small-buffer-optimized wrappers |
| Pimpl | ABI stability for shared libraries | `std::unique_ptr<Impl>` behind a stable header |
| Dependency injection | Testing with simulated hardware or clocks | Constructor parameters (references or template params) |

---

### ROS 2 rclcpp

ROS 2's C++ client library, `rclcpp`, is the most common application framework for C++ robotics code. Its structure matters for real-time design:

| Concept | Description | Design implication |
| --- | --- | --- |
| Node | Unit of computation with publishers, subscribers, timers, services, actions | Keep callbacks short and bounded |
| Executor | Dispatches callbacks (`SingleThreadedExecutor`, `MultiThreadedExecutor`, and static or events-based variants, availability varying by distribution) | Executor scheduling is not a real-time scheduler. Real-time loops are usually kept outside it or in a dedicated executor thread |
| Callback group | `MutuallyExclusive` or `Reentrant` | Controls which callbacks may run concurrently, and therefore which data needs protection |
| Composable node | Node loaded into a shared process | Enables intra-process communication and avoids serialization copies |
| Lifecycle node | State machine: unconfigured, inactive, active, finalized | Allocate and lock memory during configure, begin control on activate |
| QoS profile | Reliability, durability, history, deadline, liveliness | Use sensor-data (best-effort) profiles for high-rate streams and reliable profiles for commands, and match publishers and subscribers |

**Example:** a node that monitors joint-state freshness.

```cpp
#include <chrono>
#include <memory>

#include "rclcpp/rclcpp.hpp"
#include "sensor_msgs/msg/joint_state.hpp"

using namespace std::chrono_literals;

class JointMonitor : public rclcpp::Node {
 public:
  JointMonitor() : Node("joint_monitor") {
    sub_ = create_subscription<sensor_msgs::msg::JointState>(
        "joint_states", rclcpp::SensorDataQoS(),
        [this](sensor_msgs::msg::JointState::ConstSharedPtr msg) {
          last_stamp_ = now();
          joint_count_ = msg->name.size();
        });
    timer_ = create_wall_timer(100ms, [this]() { check_staleness(); });
  }

 private:
  void check_staleness() {
    if (last_stamp_.nanoseconds() == 0) return;          // nothing received yet
    const auto age = now() - last_stamp_;
    if (age > rclcpp::Duration(500ms)) {
      RCLCPP_WARN_THROTTLE(get_logger(), *get_clock(), 2000,
                           "joint_states stale for %.3f s", age.seconds());
    }
  }

  rclcpp::Subscription<sensor_msgs::msg::JointState>::SharedPtr sub_;
  rclcpp::TimerBase::SharedPtr timer_;
  rclcpp::Time last_stamp_{0, 0, RCL_ROS_TIME};
  std::size_t joint_count_ = 0;
};

int main(int argc, char** argv) {
  rclcpp::init(argc, argv);
  rclcpp::spin(std::make_shared<JointMonitor>());
  rclcpp::shutdown();
}
```

Both callbacks run on the default (mutually exclusive) callback group of a single-threaded executor, so `last_stamp_` needs no extra synchronization here. Under a multi-threaded executor with a reentrant group, protect shared members.

**ROS 2 real-time guidance**

- Controllers under `ros2_control` run in a controller-manager loop that calls the hardware interface `read()`, the controllers' `update()`, and then `write()` at a fixed rate. Those functions are expected to be real-time safe.
- The `realtime_tools` package provides `RealtimeBuffer` and `RealtimePublisher` for passing data between real-time and non-real-time threads without blocking [verify API details against the installed distribution].
- Dynamic message types (`std::vector`, `std::string` fields) allocate. For real-time publishing, pre-size message fields during configuration and reuse message objects.
- Middleware-level zero-copy (loaned messages) depends on the RMW implementation and message type (fixed-size, flat types) [behavior varies by middleware].

---

### Build Systems and Toolchains

#### CMake Project Template

```cmake
cmake_minimum_required(VERSION 3.20)
project(robot_ctrl LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)
set(CMAKE_EXPORT_COMPILE_COMMANDS ON)      # for clang-tidy and IDEs

option(ENABLE_ASAN  "AddressSanitizer + UBSan" OFF)
option(ENABLE_TSAN  "ThreadSanitizer"          OFF)

add_library(ctrl_core src/pid.cpp src/kinematics.cpp)
target_include_directories(ctrl_core PUBLIC include)
target_compile_options(ctrl_core PRIVATE
  -Wall -Wextra -Wpedantic -Wconversion -Wshadow -Wnon-virtual-dtor)

if(ENABLE_ASAN)
  target_compile_options(ctrl_core PUBLIC -fsanitize=address,undefined -fno-omit-frame-pointer)
  target_link_options(ctrl_core PUBLIC -fsanitize=address,undefined)
endif()
if(ENABLE_TSAN)
  target_compile_options(ctrl_core PUBLIC -fsanitize=thread)
  target_link_options(ctrl_core PUBLIC -fsanitize=thread)
endif()

enable_testing()
find_package(GTest REQUIRED)
add_executable(ctrl_tests tests/pid_test.cpp)
target_link_libraries(ctrl_tests PRIVATE ctrl_core GTest::gtest_main)
add_test(NAME ctrl_tests COMMAND ctrl_tests)
```

AddressSanitizer and ThreadSanitizer cannot be combined in one build, so run them as separate CI jobs.

#### Cross-Compilation

```cmake
# aarch64-toolchain.cmake
set(CMAKE_SYSTEM_NAME Linux)
set(CMAKE_SYSTEM_PROCESSOR aarch64)
set(CMAKE_SYSROOT /opt/sysroots/aarch64-linux)
set(CMAKE_C_COMPILER   aarch64-linux-gnu-gcc)
set(CMAKE_CXX_COMPILER aarch64-linux-gnu-g++)
set(CMAKE_FIND_ROOT_PATH_MODE_PROGRAM NEVER)
set(CMAKE_FIND_ROOT_PATH_MODE_LIBRARY ONLY)
set(CMAKE_FIND_ROOT_PATH_MODE_INCLUDE ONLY)
```

```bash
cmake -S . -B build-arm -DCMAKE_TOOLCHAIN_FILE=aarch64-toolchain.cmake -DCMAKE_BUILD_TYPE=Release
cmake --build build-arm -j
```

Embedded targets use `arm-none-eabi-gcc` (or vendor toolchains), `-mcpu`/`-mfpu`/`-mfloat-abi` flags, and a custom linker script.

#### Common Flags

| Flag | Purpose | Caution |
| --- | --- | --- |
| `-O2` | Balanced optimization | `-O3` can grow code and sometimes hurt cache behavior, so measure |
| `-Wall -Wextra -Wpedantic -Wconversion -Wshadow` | Catch bugs early | Use `-Werror` in CI, not necessarily for downstream consumers |
| `-fno-exceptions -fno-rtti` | Smaller, more predictable code | Standard library features that throw will abort |
| `-fstack-protector-strong`, `-D_FORTIFY_SOURCE=2` (or `3`) | Hardening | Fortify needs optimization enabled, and runtime cost is small but nonzero |
| `-Wl,-z,relro,-z,now` | Immediate symbol binding, which also removes lazy-binding first-call latency | Slightly slower startup |
| `-march=native` | Use host CPU features | Produces binaries that may not run on other CPUs in a fleet |
| `-ffast-math` | Speed | Breaks NaN/infinity handling and strict IEEE semantics. Avoid in safety-relevant code |
| `-g -fno-omit-frame-pointer` | Profiling and debugging | Keep symbols separate from the deployed binary |
| LTO (`-flto`) | Cross-module inlining | Longer builds, and debugging is harder |

#### Dependency and Reproducibility Practices

- Pin dependency versions (vcpkg, Conan, or a ROS distribution with a locked workspace) and record the compiler and library versions in build metadata.
- Build in containers or from a fixed toolchain image so that a fleet runs binaries produced by one known environment.
- Produce an SBOM and keep debug symbols for every released binary.

---

### Correctness and Safety Tooling

#### Undefined Behavior to Watch For

| UB category | Example | Robotics consequence | Detection |
| --- | --- | --- | --- |
| Out-of-bounds access | Index past an array end | Corrupted state, wrong actuator command | ASan, `-D_GLIBCXX_ASSERTIONS`, bounds-checked access |
| Use after free / dangling reference | Callback captures a destroyed object | Intermittent crashes | ASan, clang-tidy lifetime checks |
| Signed integer overflow | Tick counter or encoder accumulator overflow | Sudden sign flip in a position or velocity | UBSan, use unsigned for counters when wraparound is intended |
| Uninitialized read | Member never set | Non-reproducible behavior | MSan (Clang), `-Wuninitialized`, valgrind |
| Data race | Unsynchronized shared variable | Torn or stale values | TSan |
| Strict aliasing violation | `*(float*)&u32` | Compiler-dependent wrong values | `-Wstrict-aliasing`, use `std::bit_cast` |
| Invalid shift or division by zero | Shift by at least the bit width | Wrong math, SIGFPE | UBSan |
| Static initialization order | Global depends on another translation unit's global | Startup crash that varies by link order | `constinit`, explicit init functions |
| ODR violations | Different definitions of one type in different libraries | Subtle ABI-dependent bugs | LTO warnings, `-Wodr` |

#### Static Analysis and Coding Standards

- **clang-tidy** and **cppcheck** run in CI with project-specific check sets (bugprone, cert, cppcoreguidelines, performance, concurrency). Commercial analyzers (Coverity, Polyspace, PVS-Studio, and others) add deeper dataflow and standards compliance reporting.
- **MISRA C**, **MISRA C++:2023**, **CERT C/C++**, and the **C++ Core Guidelines** provide rule sets. Safety certification (IEC 61508, ISO 13849, ISO 26262 and related standards) typically requires a defined subset, a compliance matrix, and documented deviations [Unverified: the exact requirements depend on the standard, the integrity level, and the certification body].
- Treat compiler warnings as defects, and enable the strictest practical warning set on new code from the start.

#### Testing

- **Unit tests** with GoogleTest or Catch2 for algorithms, state machines, and parsers. Test boundary conditions, saturation, NaN input, and time discontinuities.
- **Property and fuzz testing** (libFuzzer, AFL++) for all code that parses external bytes (fieldbus frames, config files, network messages).
- **Hardware-in-the-loop** and simulation tests for closed-loop behavior and timing.
- **Latency tests** under load for real-time components, tracking maximum rather than average latency.

**Example:** unit test that verifies the anti-windup behavior of the PID defined earlier.

```cpp
#include <gtest/gtest.h>

TEST(Pid, SaturatedErrorDoesNotWindUpIntegrator) {
  Pid pid(PidGains{.kp = 1.0, .ki = 10.0, .kd = 0.0,
                   .out_min = -1.0, .out_max = 1.0, .d_filter_alpha = 1.0});
  pid.reset(0.0);

  for (int i = 0; i < 1000; ++i) {
    EXPECT_DOUBLE_EQ(pid.update(100.0, 0.0, 0.001), 1.0);   // saturated high
  }
  // Setpoint returns to the measurement: with a frozen integrator the output
  // drops to zero immediately instead of staying pinned by accumulated windup.
  EXPECT_DOUBLE_EQ(pid.update(0.0, 0.0, 0.001), 0.0);
}

TEST(Pid, RejectsNonPositiveTimeStep) {
  Pid pid(PidGains{.kp = 1.0});
  pid.reset(0.0);
  EXPECT_DOUBLE_EQ(pid.update(1.0, 0.0, 0.0), 0.0);
}
```

---

### Performance Engineering

Performance work on a controller is about worst-case latency and cache behavior first and throughput second. (The cache hierarchy keeps recently used 64-byte lines close to the core, so access patterns that reuse and stream data are far faster than patterns that jump around memory.)

**Principles**

- Measure first with `perf`, hardware counters, and tracing. Profile the real workload on the real target.
- Keep hot data compact and contiguous. Prefer structure-of-arrays when a loop touches only some fields of each record.
- Use `alignas` for SIMD and cache-line control, and `constexpr` tables for fixed trigonometric or calibration data.
- Prefer `float` for large perception arrays and `double` for state and accumulation, depending on accuracy requirements.
- Keep virtual dispatch and branches out of inner loops. Use templates or `if constexpr` to specialize.

**Example:** array-of-structures versus structure-of-arrays for a point cloud pass that only needs coordinates.

```cpp
#include <cstddef>
#include <vector>

// AoS: each point drags intensity and ring into the cache with x, y, z.
struct PointAoS { float x, y, z, intensity; std::uint16_t ring; };

float mean_x_aos(const std::vector<PointAoS>& pts) {
  float s = 0.0f;
  for (const auto& p : pts) s += p.x;
  return pts.empty() ? 0.0f : s / static_cast<float>(pts.size());
}

// SoA: the x array is contiguous, easy for the compiler to vectorize.
struct CloudSoA {
  std::vector<float> x, y, z, intensity;
  std::vector<std::uint16_t> ring;
};

float mean_x_soa(const CloudSoA& c) {
  float s = 0.0f;
  for (float v : c.x) s += v;
  return c.x.empty() ? 0.0f : s / static_cast<float>(c.x.size());
}
```

The SoA version reads 4 bytes per point instead of 20 (with padding) and usually vectorizes more readily [Inference: the benefit depends on compiler, flags, and CPU, so benchmark]. Summing floats in a single accumulator also loses precision for very large clouds, so consider `double` accumulation or pairwise summation.

---

### Interoperability

#### C ABI Boundary

C++ name mangling, exceptions, and the standard library layout differ between compilers and versions. A stable plugin or SDK interface therefore exposes plain C functions and opaque handles:

```cpp
// robot_api.h
#ifdef __cplusplus
extern "C" {
#endif

typedef struct RobotHandle RobotHandle;       // opaque

RobotHandle* robot_create(const char* config_path);
int          robot_step(RobotHandle* h, double dt);      // returns 0 on success
void         robot_destroy(RobotHandle* h);

#ifdef __cplusplus
}
#endif
```

Rules at the boundary: no exceptions crossing it (catch and convert to error codes), no STL types in signatures, explicit ownership (who allocates, who frees), and fixed-width integer types.

#### Standard Library ABI

Mixing objects built with different standard library ABIs can produce link errors or runtime crashes. For example, libstdc++ has a dual ABI selected by `_GLIBCXX_USE_CXX11_ABI`. Build all components of one process with the same toolchain, or isolate them behind a C interface.

#### Python Bindings

pybind11 and nanobind expose C++ classes to Python for tooling, notebooks, and orchestration. Keep numerical work in C++ and pass arrays through the buffer protocol (NumPy arrays) without copying. Release the Python GIL around long-running native calls where the library supports it.

---

### Common Pitfalls

| Pitfall | Consequence | Better practice |
| --- | --- | --- |
| Allocating in the control loop (`std::vector::push_back`, `std::string`) | Latency spikes, page faults | Reserve at init, use fixed-capacity or `std::pmr` buffers |
| Using `volatile` as a synchronization primitive | Data races, torn values | `std::atomic`, proper memory ordering |
| Relying on `std::mutex` between RT and non-RT threads | Priority inversion | Lock-free queues or priority-inheritance mutexes |
| Ignoring return values of system calls (`mlockall`, `sched_setscheduler`, `read`) | Silent loss of real-time properties | `[[nodiscard]]`, wrapper functions, startup self-checks |
| Throwing exceptions through the real-time path | Non-deterministic latency, `std::terminate` on `noexcept` boundaries | Error codes or `std::expected` |
| Mixing units and frames with bare `double` | Unit and frame bugs | Strong types and frame-tagged types |
| Type punning through pointer casts or unions (in C++) | Strict-aliasing UB | `std::bit_cast`, `std::memcpy` |
| Packed struct overlay on bus data | Unaligned access, endianness bugs | Explicit field loaders |
| Unbounded loops over external data | Missed deadlines | Hard iteration limits, input validation |
| `-ffast-math` everywhere | NaN checks removed, results differ across builds | Targeted flags, and `std::isfinite` checks at boundaries |
| Static initialization order dependencies | Startup crashes dependent on link order | `constinit`, function-local statics (init phase only), explicit init |
| Global `shared_ptr` and callbacks capturing `this` | Dangling references at shutdown | Clear ownership model, deterministic shutdown order |
| No watchdog or safe-state path | A software fault leaves actuators energized | Independent watchdog, defined fail-safe outputs |
| Testing only on x86 | Missed weak-memory and alignment bugs | CI on the target architecture, including sanitizer builds |

---

**Conclusion**

C and C++ remain central to robotics because they allow control over memory, timing, and hardware that higher-level languages abstract away. That control is only valuable when exercised deliberately: allocate during initialization, run a bounded and allocation-free steady-state loop, isolate real-time work from everything else through lock-free handoff, express units and states in the type system, and treat undefined behavior as a safety hazard. A mature project pairs the language with its ecosystem: strict warnings, sanitizers, static analysis, a coding standard, reproducible builds, tests against simulated and real hardware, and measured worst-case latency on the actual target.

**Related Topics**

- Real-time Linux (PREEMPT_RT), memory locking, page faults, and cache effects
- Rust for robotics and memory-safe alternatives to C and C++
- Python for robotics orchestration, and C++ bindings with pybind11 and nanobind
- ROS 2 architecture: executors, QoS, lifecycle nodes, and `ros2_control`
- Lock-free data structures and the C++ memory model
- MISRA C, MISRA C++, CERT, and certification workflows (IEC 61508, ISO 13849)
- Embedded RTOS design (FreeRTOS, Zephyr) and micro-ROS
- Linear algebra, kinematics, and dynamics libraries (Eigen, Pinocchio, KDL, Drake)
- Compile-time programming: templates, concepts, `constexpr`, and reflection
- Profiling and tracing (`perf`, `ftrace`, LTTng, tracy) for latency analysis
- Build systems, cross-compilation, and reproducible toolchains (CMake, Yocto, Bazel, colcon)
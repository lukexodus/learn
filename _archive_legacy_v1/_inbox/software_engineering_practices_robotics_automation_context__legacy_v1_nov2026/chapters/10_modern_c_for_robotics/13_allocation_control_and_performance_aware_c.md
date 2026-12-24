## Allocation Control and Performance Aware C++


### Overview

**Allocation control** is the discipline of deciding where, when, and how a program obtains memory so that timing-critical code never depends on an unpredictable allocator. In robotics, a control loop that runs at 1 kHz has a 1 ms budget per cycle. A single call to `malloc` that takes a lock, walks a free list, or triggers a page fault can consume a large part of that budget or miss the deadline entirely.

**Performance-aware C++** extends this idea to the whole hardware path: cache behavior, data layout, branch predictability, vectorization, and thread interaction. The guiding principle is that worst-case latency and jitter matter more than average throughput on the real-time path.

**Key Points**

- A **hard real-time** path has deadlines whose violation is a failure (motor current loops, safety monitors). A **soft real-time** path tolerates occasional misses (perception, logging).
- General-purpose allocators (`malloc`, `operator new`) have no worst-case bound. Their latency depends on fragmentation, lock contention, and whether the kernel must supply new pages. Behavior varies by libc and platform.
- The standard strategy is a **two-phase lifecycle**: allocate and initialize everything during startup (non-real-time), then run the steady-state loop with zero allocations.
- Measure first. Intuition about where time goes is often wrong, so profile with representative workloads.

### Architecture of a Real-Time Robotics Process

```mermaid
flowchart TD
    subgraph INIT[Phase 1: Initialization - non-real-time]
        A1[Parse config] --> A2[Allocate pools / arenas / vectors]
        A2 --> A3[Pre-fault and lock memory: mlockall]
        A3 --> A4[Set thread priority and CPU affinity]
    end
    subgraph RT[Phase 2: Steady state - real-time thread]
        B1[Read sensors] --> B2[Compute control law on preallocated buffers]
        B2 --> B3[Write actuators]
        B3 --> B4[Push telemetry to lock-free queue]
        B4 --> B1
    end
    subgraph NRT[Non-real-time threads]
        C1[Logging / disk I/O]
        C2[Networking / ROS 2 middleware]
        C3[Planning / perception]
    end
    INIT --> RT
    B4 -. SPSC queue .-> C1
    C2 -. lock-free mailbox .-> B2
    C3 -. lock-free mailbox .-> B2
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 260" width="640" height="260" font-family="monospace" font-size="12">
<text x="320" y="20" text-anchor="middle" font-weight="bold">Memory Lifecycle Timeline (svg_diagram)</text>
<rect x="20" y="40" width="230" height="60" rx="6" fill="#dbeafe" stroke="#1e40af" />
<text x="135" y="65" text-anchor="middle">Startup</text>
<text x="135" y="85" text-anchor="middle">allocate, reserve, mlockall</text>
<rect x="270" y="40" width="350" height="60" rx="6" fill="#dcfce7" stroke="#166534" />
<text x="445" y="65" text-anchor="middle">Steady state</text>
<text x="445" y="85" text-anchor="middle">zero heap calls, bounded work per tick</text>
<line x1="20" y1="130" x2="620" y2="130" stroke="#111" />
<text x="20" y="150">t=0</text>
<text x="270" y="150">RT start</text>
<text x="580" y="150">time</text>
<rect x="270" y="170" width="350" height="24" fill="#fee2e2" stroke="#991b1b" />
<text x="445" y="187" text-anchor="middle">forbidden: new, malloc, locks, I/O, page faults</text>
<rect x="270" y="205" width="350" height="24" fill="#fef3c7" stroke="#92400e" />
<text x="445" y="222" text-anchor="middle">allowed: arithmetic, preallocated buffers, atomics</text>
</svg>

### Why the Default Allocator Is a Problem

1. **Unbounded latency.** Free-list search, arena locking, and coalescing have no worst-case time bound.
2. **Lock contention.** Threads share allocator state, so a non-real-time thread holding an allocator lock can block a real-time thread (a form of **priority inversion**). Some allocators use per-thread caches that reduce but do not eliminate this.
3. **Page faults.** The first touch of freshly mapped memory triggers a minor page fault handled by the kernel, which is slow and non-deterministic.
4. **Fragmentation.** Long-running robots that allocate and free objects of varied sizes can suffer growth in resident memory and degraded locality.
5. **Hidden allocations.** Many standard facilities allocate implicitly: `std::string` beyond the small-string buffer, `std::vector::push_back` on growth, `std::function` with large captures, `std::make_shared`, `std::map` insertions, exception throwing, and iostream formatting. Small-buffer thresholds are implementation-defined.

### Detecting Allocations

You cannot control what you cannot see. Common techniques:

- **Global `operator new` hooks** that assert or count when called inside a marked real-time region.
- **Allocator interposition** using `LD_PRELOAD` or linker wrapping (`-Wl,--wrap=malloc`).
- **Tools**: Valgrind (`massif`, `callgrind`), heaptrack, `ltrace`, perf, and sanitizers. Real-time-specific tools such as RealtimeSanitizer (RTSan, in the LLVM toolchain) flag calls to blocking or allocating functions in code annotated as real-time (availability and annotation syntax are version-dependent; consult your compiler documentation).

```cpp
// Minimal allocation guard for tests and debug builds
#include <atomic>
#include <cstdio>
#include <cstdlib>
#include <new>

namespace rt_guard {
inline thread_local bool in_rt_region = false;
inline std::atomic<unsigned long> violations{0};

struct Scope {
    Scope()  { in_rt_region = true;  }
    ~Scope() { in_rt_region = false; }
};
}  // namespace rt_guard

void* operator new(std::size_t n) {
    if (rt_guard::in_rt_region) {
        rt_guard::violations.fetch_add(1, std::memory_order_relaxed);
        // In a debug build you might abort here to get a backtrace.
    }
    if (void* p = std::malloc(n)) return p;
    throw std::bad_alloc{};
}
void operator delete(void* p) noexcept {
    if (rt_guard::in_rt_region) rt_guard::violations.fetch_add(1, std::memory_order_relaxed);
    std::free(p);
}
void operator delete(void* p, std::size_t) noexcept { operator delete(p); }
```

**Key Points**

- The array forms (`operator new[]`), aligned forms, and `nothrow` forms are separate overloads and need their own hooks for complete coverage.
- Do not use `printf`-style output inside the hook on a real allocation path in production. Formatting may itself allocate or block.
- Keep this guard out of release builds, or reduce it to a counter.

### Strategy 1: Preallocate Containers

The simplest technique is to size standard containers once and never grow them.

```cpp
#include <vector>
#include <Eigen/Dense>

class Estimator {
public:
    explicit Estimator(std::size_t max_meas) {
        residuals_.reserve(max_meas);       // capacity fixed at startup
        innovation_.resize(kStateDim);      // sized once
        P_.setIdentity();
    }

    void update(const double* meas, std::size_t n) {
        residuals_.clear();                 // keeps capacity, no deallocation
        for (std::size_t i = 0; i < n; ++i)
            residuals_.push_back(meas[i]);  // no reallocation as long as n <= max_meas
        // ...
    }

private:
    static constexpr int kStateDim = 6;
    std::vector<double> residuals_;
    Eigen::Matrix<double, kStateDim, 1> innovation_;
    Eigen::Matrix<double, kStateDim, kStateDim> P_;
};
```

- `reserve` sets capacity but not size. `clear` sets size to zero and keeps capacity in practice for `std::vector` (the standard guarantees `clear` does not reduce capacity).
- Guard against exceeding capacity: check `size() < capacity()` and reject or drop, rather than allowing growth.
- Prefer **fixed-size Eigen types** (`Eigen::Matrix<double, 6, 6>`) over `Eigen::MatrixXd` for small known dimensions. Fixed-size objects live on the stack or inside the owning object and never touch the heap. Very large fixed-size matrices can overflow the stack, so Eigen documents limits and suggests dynamic sizes beyond a few dozen elements.

### Strategy 2: Fixed-Capacity Containers

When the maximum size is known at compile time, a container that stores elements inline eliminates the heap entirely.

```cpp
#include <array>
#include <cstddef>
#include <new>
#include <utility>

template <class T, std::size_t N>
class StaticVector {
public:
    StaticVector() = default;
    StaticVector(const StaticVector&) = delete;            // keep the example minimal
    StaticVector& operator=(const StaticVector&) = delete;
    ~StaticVector() { clear(); }

    bool push_back(const T& v) {
        if (size_ == N) return false;                      // no growth, report failure
        new (&data_[size_]) T(v);                          // placement new into inline storage
        ++size_;
        return true;
    }
    void clear() {
        while (size_ > 0) { --size_; ptr(size_)->~T(); }
    }
    std::size_t size() const { return size_; }
    T& operator[](std::size_t i) { return *ptr(i); }
    const T& operator[](std::size_t i) const { return *ptr(i); }

private:
    T* ptr(std::size_t i) { return std::launder(reinterpret_cast<T*>(&data_[i])); }
    const T* ptr(std::size_t i) const { return std::launder(reinterpret_cast<const T*>(&data_[i])); }

    alignas(T) unsigned char data_[N][sizeof(T)];
    std::size_t size_{0};
};
```

Existing implementations can be used instead of writing your own: `boost::container::static_vector`, `boost::container::small_vector` (inline storage that falls back to the heap), `etl::vector` from the Embedded Template Library, and `std::inplace_vector` (added in C++26; check compiler and library support). `std::array` is the right choice when the size is fixed.

### Strategy 3: Polymorphic Memory Resources (`std::pmr`)

C++17 provides `std::pmr` (in `<memory_resource>`), which lets standard containers draw from a caller-chosen memory resource without changing the container's element type semantics.

```cpp
#include <array>
#include <cstddef>
#include <memory_resource>
#include <vector>

class ControlCycle {
public:
    ControlCycle()
        : arena_(buffer_.data(), buffer_.size(), std::pmr::null_memory_resource()),
          waypoints_(&arena_) {}

    void run_tick(std::size_t n) {
        waypoints_.clear();
        for (std::size_t i = 0; i < n; ++i) waypoints_.push_back(static_cast<double>(i));
        // If the arena is exhausted, null_memory_resource throws std::bad_alloc,
        // which makes overflow an explicit, testable failure instead of a hidden heap call.
    }

private:
    alignas(std::max_align_t) std::array<std::byte, 64 * 1024> buffer_{};
    std::pmr::monotonic_buffer_resource arena_;
    std::pmr::vector<double> waypoints_;
};
```

**Resource types**

| Resource | Behavior | Robotics use |
| --- | --- | --- |
| `monotonic_buffer_resource` | Bump-pointer allocation; `deallocate` is a no-op; memory is reclaimed only by `release()` or destruction | Per-tick or per-planning-query scratch space |
| `unsynchronized_pool_resource` | Size-class pools, no locking | Single-threaded object churn |
| `synchronized_pool_resource` | Size-class pools with locking | Shared between threads (locks make it unsuitable for hard real-time paths) |
| `null_memory_resource()` | Always fails | Upstream of a fixed buffer to forbid heap fallback |
| Custom `memory_resource` | Derive and implement `do_allocate`, `do_deallocate`, `do_is_equal` | Shared-memory segments, pinned or GPU-visible memory |

**Key Points**

- `monotonic_buffer_resource` with a fixed initial buffer and `null_memory_resource()` as upstream gives a deterministic bump allocator. Its `release()` resets the arena in constant time regardless of how many objects were allocated, but it does not run destructors, so it is appropriate for trivially destructible data or objects you destroy yourself.
- pmr containers propagate their allocator to nested pmr containers (for example `pmr::vector<pmr::string>`), which is a common source of accidental heap use if an inner container is constructed without the resource.
- pmr adds one indirect (virtual) call per allocation. Its cost is small relative to a general heap call but not zero.

### Strategy 4: Custom Allocators, Pools, and Arenas

#### Fixed-size object pool (free list)

```cpp
#include <cstddef>
#include <new>
#include <utility>
#include <vector>

// Single-threaded pool. O(1) acquire and release. No heap use after construction.
template <class T>
class ObjectPool {
public:
    explicit ObjectPool(std::size_t capacity)
        : storage_(capacity), free_(capacity) {
        for (std::size_t i = 0; i < capacity; ++i) free_[i] = capacity - 1 - i;
    }

    template <class... Args>
    T* acquire(Args&&... args) {
        if (free_.empty()) return nullptr;              // exhaustion is an explicit outcome
        const std::size_t idx = free_.back();
        free_.pop_back();                                // pop does not free capacity
        return new (&storage_[idx]) T(std::forward<Args>(args)...);
    }

    void release(T* p) {
        p->~T();
        auto* slot = reinterpret_cast<Slot*>(p);
        free_.push_back(static_cast<std::size_t>(slot - storage_.data()));
    }

private:
    struct alignas(T) Slot { unsigned char bytes[sizeof(T)]; };
    std::vector<Slot> storage_;
    std::vector<std::size_t> free_;                     // capacity == pool capacity, so push_back never reallocates
};
```

The free-list vector is constructed with `capacity` elements and only ever shrinks and regrows within that capacity, so no reallocation occurs after startup. A production pool would also handle multithreading, double-free detection, and alignment beyond `alignas(T)` on the slot.

#### Arena (region) allocation

An arena hands out consecutive slices of a large block and frees everything at once. It fits data with a shared lifetime, such as one planning query or one frame of perception.

$$\text{addr}_{k+1} = \text{align}(\text{addr}_k + \text{size}_k,\ \text{alignment}_{k+1})$$

where $\text{align}(x, a) = (x + a - 1)\ \&\ \sim(a - 1)$ for a power-of-two alignment $a$.

```cpp
#include <cstddef>
#include <cstdint>

class Arena {
public:
    Arena(void* buf, std::size_t size)
        : base_(static_cast<std::uint8_t*>(buf)), size_(size), off_(0) {}

    void* allocate(std::size_t n, std::size_t align = alignof(std::max_align_t)) {
        const std::size_t cur = reinterpret_cast<std::uintptr_t>(base_) + off_;
        const std::size_t aligned = (cur + align - 1) & ~(align - 1);
        const std::size_t new_off = aligned - reinterpret_cast<std::uintptr_t>(base_) + n;
        if (new_off > size_) return nullptr;             // out of arena space
        off_ = new_off;
        return base_ + (aligned - reinterpret_cast<std::uintptr_t>(base_));
    }
    void reset() { off_ = 0; }                           // O(1) bulk free

private:
    std::uint8_t* base_;
    std::size_t size_, off_;
};
```

#### Stateful allocators for standard containers

Any type meeting the C++ Allocator requirements can be passed as the last template argument of a standard container. The minimal modern form needs `value_type`, `allocate`, `deallocate`, and equality operators.

```cpp
template <class T>
struct ArenaAllocator {
    using value_type = T;
    explicit ArenaAllocator(Arena* a) noexcept : arena(a) {}
    template <class U> ArenaAllocator(const ArenaAllocator<U>& o) noexcept : arena(o.arena) {}

    T* allocate(std::size_t n) {
        if (void* p = arena->allocate(n * sizeof(T), alignof(T))) return static_cast<T*>(p);
        throw std::bad_alloc{};
    }
    void deallocate(T*, std::size_t) noexcept {}          // arena frees in bulk

    Arena* arena;
};
template <class T, class U>
bool operator==(const ArenaAllocator<T>& a, const ArenaAllocator<U>& b) { return a.arena == b.arena; }
template <class T, class U>
bool operator!=(const ArenaAllocator<T>& a, const ArenaAllocator<U>& b) { return !(a == b); }
```

The allocator type becomes part of the container type (`std::vector<T, ArenaAllocator<T>>`), which is the main ergonomic cost compared to `std::pmr`.

### Strategy 5: Avoiding Hidden Allocations

| Facility | Hidden allocation | Alternative |
| --- | --- | --- |
| `std::function` | May heap-allocate for captures beyond the small buffer | `std::function_ref` (C++26), templates or `auto` callables, function pointers plus context, `etl::delegate`, `std::move_only_function` with care (still may allocate) |
| `std::string` | Allocates past the SSO limit; `+` and formatting allocate | `std::string_view`, fixed `char[N]` buffers, `std::to_chars` / `std::from_chars` into a stack buffer, `std::format_to` into a fixed buffer |
| `std::shared_ptr` / `make_shared` | Control block allocation; atomic refcount traffic | `unique_ptr`, raw non-owning pointers or references, pool-backed intrusive pointers |
| `std::map`, `std::unordered_map`, `std::list` | One node allocation per element | Sorted `std::vector`, flat maps, `std::array` with index enumerations, pmr variants with a pool |
| Exceptions | Throw allocates the exception object and unwinding is slow and non-deterministic | Error codes, `std::expected` (C++23) or `tl::expected`, or compile with `-fno-exceptions` where policy allows |
| `std::thread` / `std::async` | Allocates state | Create threads at startup; reuse them |
| iostream | Locale, buffering, and formatting allocate | Preformatted messages via `std::to_chars` and a lock-free log queue |
| `dynamic_cast`, RTTI | Not an allocation, but slow and variable | Static polymorphism, tagged variants (`std::variant`) |

```cpp
// std::variant avoids heap use for closed sets of message types
#include <variant>
struct Stop {};
struct MoveTo { double x, y, z; };
struct SetGain { int joint; double kp; };
using Command = std::variant<Stop, MoveTo, SetGain>;   // sizeof(Command) is fixed, stored inline
```

### Strategy 6: Real-Time Memory Setup on Linux

Avoiding `new` is not enough. The kernel can still delay a real-time thread through page faults or swap.

```cpp
#include <sys/mman.h>
#include <pthread.h>
#include <sched.h>
#include <cstdio>
#include <cstring>

bool configure_realtime(int priority, int cpu) {
    // 1. Lock current and future pages into RAM so they are never swapped out
    if (mlockall(MCL_CURRENT | MCL_FUTURE) != 0) { std::perror("mlockall"); return false; }

    // 2. Real-time scheduling policy for this thread (requires privileges or rlimits)
    sched_param sp{};
    sp.sched_priority = priority;
    if (pthread_setschedparam(pthread_self(), SCHED_FIFO, &sp) != 0) {
        std::fprintf(stderr, "SCHED_FIFO failed\n");
        return false;
    }

    // 3. Pin to a dedicated core (ideally isolated with the isolcpus kernel parameter)
    cpu_set_t set;
    CPU_ZERO(&set);
    CPU_SET(cpu, &set);
    return pthread_setaffinity_np(pthread_self(), sizeof(set), &set) == 0;
}

// 4. Pre-fault: touch every page of a buffer before entering the RT loop
void prefault(void* p, std::size_t n) {
    volatile unsigned char* b = static_cast<volatile unsigned char*>(p);
    for (std::size_t i = 0; i < n; i += 4096) b[i] = 0;   // 4096 is a common page size; query sysconf(_SC_PAGESIZE)
}
```

**Key Points**

- `MCL_FUTURE` locks pages mapped after the call, but a later allocation still needs the pages to exist. Pre-fault buffers at startup so first-touch faults occur in the initialization phase.
- Thread stacks also fault on first use. Pre-fault a stack-sized region at the top of the RT thread, or configure the stack size and touch it once.
- Glibc tunables (`mallopt(M_MMAP_THRESHOLD, ...)`, `M_TRIM_THRESHOLD`, `M_ARENA_MAX`) can reduce trimming and per-thread arena behavior. Exact effects vary by glibc version, so verify on the target system.
- A stock (non-`PREEMPT_RT`) Linux kernel gives soft real-time behavior at best. A `PREEMPT_RT` kernel or a dedicated RTOS (such as Xenomai or Zephyr) offers stronger latency bounds. Achievable latencies depend on hardware and configuration.
- `SCHED_FIFO` threads that spin can starve the system. Use a watchdog and consider RT throttling settings.

### Strategy 7: Lock-Free Communication Between Real-Time and Non-Real-Time Code

Mutexes can block on a lower-priority thread. The typical pattern is a **single-producer single-consumer (SPSC) ring buffer** with wait-free operations.

```cpp
#include <array>
#include <atomic>
#include <cstddef>

template <class T, std::size_t N>
class SpscQueue {
    static_assert((N & (N - 1)) == 0, "N must be a power of two");
public:
    bool push(const T& v) {                                   // producer thread only
        const auto h = head_.load(std::memory_order_relaxed);
        const auto next = (h + 1) & (N - 1);
        if (next == tail_.load(std::memory_order_acquire)) return false;   // full
        buf_[h] = v;
        head_.store(next, std::memory_order_release);
        return true;
    }
    bool pop(T& out) {                                        // consumer thread only
        const auto t = tail_.load(std::memory_order_relaxed);
        if (t == head_.load(std::memory_order_acquire)) return false;      // empty
        out = buf_[t];
        tail_.store((t + 1) & (N - 1), std::memory_order_release);
        return true;
    }
private:
    alignas(64) std::atomic<std::size_t> head_{0};            // separate cache lines
    alignas(64) std::atomic<std::size_t> tail_{0};
    std::array<T, N> buf_{};
};
```

- The queue has a capacity of $N-1$ elements because one slot distinguishes full from empty.
- `alignas(64)` places the indices on different cache lines to avoid **false sharing**. The 64-byte line size is typical for x86-64 and many ARM cores but not universal. `std::hardware_destructive_interference_size` (C++17, library support varies) is the portable constant.
- When the queue is full, decide on a policy in advance: drop the newest, overwrite the oldest, or increment a drop counter. Blocking is not an option on the RT side.
- For sharing the latest value of a small struct (a setpoint or configuration), a **triple buffer** or a **seqlock** gives the reader a consistent snapshot without blocking the writer. Both require careful memory ordering and are best taken from a reviewed library.

### Strategy 8: Data Layout and Cache Behavior

After allocation is under control, memory access patterns dominate.

- **Contiguity.** Iterating a `std::vector<T>` is prefetch-friendly. Pointer-chasing structures (`std::list`, trees, `vector<unique_ptr<T>>`) cause cache misses.
- **AoS vs SoA.** An **array of structures** stores whole records together. A **structure of arrays** stores each field contiguously, which suits loops that touch only a few fields and enables vectorization.

```cpp
// AoS: reading only x wastes cache bandwidth on y, z, intensity
struct PointAoS { float x, y, z, intensity; };
std::vector<PointAoS> cloud_aos;

// SoA: a pass over x reads a dense stream
struct CloudSoA {
    std::vector<float> x, y, z, intensity;
};
```

- **Alignment.** Align data used with SIMD to the vector width (`alignas(32)` or `alignas(64)`). Eigen aligns fixed-size vectorizable types automatically in most cases, and pre-C++17 standards needed `Eigen::aligned_allocator` for containers. C++17 aligned `new` removes most of that need.
- **False sharing.** Two threads writing to different variables on the same cache line cause coherence traffic. Pad or align per-thread data.
- **Struct padding.** Order members from largest to smallest alignment to reduce padding, and check with `static_assert(sizeof(T) == expected)`.
- **NUMA.** On multi-socket machines, allocate memory on the node local to the thread that uses it (`numactl`, `libnuma`, first-touch policy).

Estimating whether a loop is memory-bound uses **arithmetic intensity** $I$ (FLOPs per byte moved) and the roofline model:

$$P_{\text{attainable}} = \min\left(P_{\text{peak}},\ I \cdot B_{\text{mem}}\right)$$

where $B_{\text{mem}}$ is memory bandwidth. A loop with low $I$ (such as summing a large array) is limited by bandwidth, so layout improvements help more than extra arithmetic optimizations.

### Strategy 9: Move Semantics, Copy Elision, and Passing Conventions

- Pass large objects by `const&` or by non-owning views (`std::span`, `Eigen::Ref`, `std::string_view`) rather than by value.
- Return by value where the object is constructed in the return statement or named return value optimization applies. C++17 guarantees elision for prvalues.
- Do not `std::move` a local in a return statement. It disables NRVO.
- Mark move constructors `noexcept`. `std::vector` reallocation uses move only when it is `noexcept` (otherwise it copies to preserve the strong exception guarantee).
- Use **output parameters** or preallocated result buffers (`void solve(const Input&, Output& out)`) in hot paths so callers control storage.
- Eigen expression templates can create temporaries unexpectedly. Use `.noalias()` on matrix products when the destination does not alias operands, and prefer `Eigen::Map`/`Ref` over copies.

```cpp
#include <Eigen/Dense>

// No heap use: fixed sizes, in-place output, noalias avoids an aliasing temporary
void step(const Eigen::Matrix<double, 6, 6>& A,
          const Eigen::Matrix<double, 6, 1>& x,
          Eigen::Matrix<double, 6, 1>& x_next) {
    x_next.noalias() = A * x;
}
```

To detect Eigen heap use in tests, Eigen provides `EIGEN_RUNTIME_NO_MALLOC` with `Eigen::internal::set_is_malloc_allowed(false)`, which asserts when Eigen tries to allocate (assertions must be enabled, so this applies to debug builds).

```cpp
#define EIGEN_RUNTIME_NO_MALLOC
#include <Eigen/Dense>

void test_no_alloc(Eigen::MatrixXd& A, Eigen::MatrixXd& B, Eigen::MatrixXd& C) {
    Eigen::internal::set_is_malloc_allowed(false);
    C.noalias() = A * B;                                     // asserts if Eigen allocates
    Eigen::internal::set_is_malloc_allowed(true);
}
```

### Strategy 10: Compile-Time Computation and Static Dispatch

Moving work to compile time removes runtime allocation and computation.

- `constexpr` and `consteval` functions can precompute lookup tables, trigonometric tables, and filter coefficients.
- Templates and **CRTP** replace virtual dispatch with static dispatch, allowing inlining and removing vtable indirection.
- `std::array` and `std::span` express fixed-size and view semantics at zero cost.
- `if constexpr` selects code paths at compile time.

```cpp
#include <array>
#include <cmath>
#include <cstddef>

// C++23 constexpr math is not guaranteed in std::sin, so use a portable series here.
constexpr double taylor_sin(double x) {
    double term = x, sum = x;
    for (int i = 1; i < 10; ++i) {
        term *= -x * x / ((2 * i) * (2 * i + 1));
        sum += term;
    }
    return sum;
}

template <std::size_t N>
constexpr std::array<double, N> make_sin_table() {
    std::array<double, N> t{};
    for (std::size_t i = 0; i < N; ++i)
        t[i] = taylor_sin(2.0 * 3.14159265358979323846 * static_cast<double>(i) / static_cast<double>(N));
    return t;
}

inline constexpr auto kSinTable = make_sin_table<256>();  // computed by the compiler
```

CRTP example of static polymorphism for a control law:

```cpp
template <class Derived>
struct ControllerBase {
    double compute(double err, double derr) {
        return static_cast<Derived*>(this)->compute_impl(err, derr);  // inlinable, no vtable
    }
};
struct PD : ControllerBase<PD> {
    double kp{1.0}, kd{0.1};
    double compute_impl(double e, double de) { return kp * e + kd * de; }
};
```

### Strategy 11: Measuring Performance Correctly

**Latency metrics for real-time loops** should include more than the mean: minimum, median, 99th, 99.9th percentile, and maximum. A loop with a 20 microsecond mean and a 3 ms maximum still misses deadlines.

**Jitter** for a periodic loop with target period $T$ and measured wake times $t_n$:

$$J_n = (t_{n+1} - t_n) - T$$

```cpp
#include <algorithm>
#include <array>
#include <chrono>
#include <cstdint>
#include <ctime>
#include <vector>

struct LatencyStats {
    std::int64_t min_ns{INT64_MAX}, max_ns{0}, sum_ns{0}, count{0};
    void add(std::int64_t v) {                                // no allocation, safe on the RT path
        min_ns = std::min(min_ns, v);
        max_ns = std::max(max_ns, v);
        sum_ns += v; ++count;
    }
};

// Periodic loop using absolute time to avoid drift accumulation
void run_loop(std::int64_t period_ns, LatencyStats& stats) {
    timespec next{};
    clock_gettime(CLOCK_MONOTONIC, &next);
    for (;;) {
        next.tv_nsec += period_ns;
        while (next.tv_nsec >= 1'000'000'000L) { next.tv_nsec -= 1'000'000'000L; ++next.tv_sec; }
        clock_nanosleep(CLOCK_MONOTONIC, TIMER_ABSTIME, &next, nullptr);

        timespec now{};
        clock_gettime(CLOCK_MONOTONIC, &now);
        const std::int64_t lateness =
            (now.tv_sec - next.tv_sec) * 1'000'000'000LL + (now.tv_nsec - next.tv_nsec);
        stats.add(lateness);
        // control work here
    }
}
```

**Tools**

| Purpose | Tool |
| --- | --- |
| Microbenchmarks | Google Benchmark (use `benchmark::DoNotOptimize` and `ClobberMemory` to prevent elimination) |
| CPU profiling | `perf`, VTune, Tracy, Instruments |
| Heap profiling | heaptrack, Valgrind massif, `jemalloc` / `tcmalloc` profilers |
| Real-time latency | `cyclictest` (rt-tests), `ftrace`, `trace-cmd`, LTTng |
| Cache and branches | `perf stat -e cache-misses,branch-misses`, `perf c2c` for false sharing |
| Correctness under optimization | ASan, UBSan, TSan (note that sanitizers change timing, so use them for correctness and not for latency numbers) |

**Key Points**

- Benchmark on the target hardware with the same compiler flags, CPU frequency governor, and isolation as production. Results from a development laptop may not transfer.
- Warm up caches and branch predictors before timing, and report distributions.
- Use `-O2` or `-O3`, and evaluate `-march=native` carefully: it ties the binary to a CPU generation. Link-time optimization and profile-guided optimization can help, but their gains are workload-dependent [Inference: measure per project].

### Strategy 12: Alternative Global Allocators

If some allocation must remain on non-real-time paths, a better global allocator can improve throughput and fragmentation.

| Allocator | Notes |
| --- | --- |
| glibc `ptmalloc` | Default on Linux. Per-thread arenas. Tunable via `mallopt` and environment variables |
| jemalloc | Strong fragmentation behavior and profiling; widely used in long-running services |
| tcmalloc | Thread-caching design with profiling support |
| mimalloc | Small and fast, with a simple API and secure mode |
| TLSF | Two-Level Segregated Fit. O(1) allocation and free with bounded worst case, designed for real-time use, typically used as a private pool |

Swapping the global allocator improves average behavior but does **not** make `malloc` real-time safe. For hard real-time code, keep the RT thread off the general heap and use a private pool or TLSF instance.

### Worked Example: A Zero-Allocation Control Cycle

```cpp
#include <Eigen/Dense>
#include <array>
#include <atomic>
#include <cstdint>

constexpr int kJoints = 7;
using Vec = Eigen::Matrix<double, kJoints, 1>;

struct Telemetry { std::uint64_t tick; Vec q; Vec tau; };

// SpscQueue as defined in Strategy 7
SpscQueue<Telemetry, 1024> telemetry_q;
std::atomic<std::uint64_t> dropped{0};
std::atomic<bool> stop{false};

struct Setpoint { Vec q_des; };
// Latest-value mailbox written by a non-RT planner. Real code would use a triple buffer or seqlock.
// Shown here as two slots plus an atomic index for illustration only.
struct SetpointMailbox {
    std::array<Setpoint, 2> slot{};
    std::atomic<int> active{0};
    void publish(const Setpoint& s) {                       // non-RT writer
        const int next = 1 - active.load(std::memory_order_acquire);
        slot[next] = s;
        active.store(next, std::memory_order_release);
    }
    const Setpoint& read() const { return slot[active.load(std::memory_order_acquire)]; }
    // [Inference] A slow reader can still observe a slot being overwritten by two rapid publishes.
    // Production code should use a triple buffer or seqlock for tear-free snapshots.
};

void rt_thread(Vec kp, Vec kd, SetpointMailbox& sp) {
    Vec q, dq, tau;
    q.setZero(); dq.setZero();
    std::uint64_t tick = 0;
    while (!stop.load(std::memory_order_relaxed)) {
        // read_sensors(q, dq);                             // driver writes into preallocated vectors
        const Setpoint& s = sp.read();
        tau = kp.cwiseProduct(s.q_des - q) - kd.cwiseProduct(dq);   // fixed-size Eigen, no heap
        // write_actuators(tau);

        Telemetry t{tick++, q, tau};
        if (!telemetry_q.push(t)) dropped.fetch_add(1, std::memory_order_relaxed);
        // wait_for_next_period();
    }
}
```

This loop performs no `new`, takes no locks, uses fixed-size Eigen types, and has a deterministic drop policy for telemetry. The logging thread drains `telemetry_q` in the non-real-time domain and performs formatting and disk I/O there.

### Design Checklist

1. Identify real-time boundaries and classify each thread as hard RT, soft RT, or non-RT.
2. Enumerate all allocations reachable from the RT path (static analysis, guard hooks, RTSan, tests).
3. Preallocate at startup and pre-fault the memory. Lock pages with `mlockall`.
4. Replace node-based and type-erased containers with contiguous, fixed-capacity, or pool-backed equivalents.
5. Communicate across the RT boundary with wait-free queues and snapshot buffers only.
6. Replace exceptions and iostream on the RT path with error codes and preformatted lock-free logging.
7. Choose data layouts (SoA, alignment, padding) based on measured access patterns.
8. Profile latency distributions on the target hardware and track worst-case values in CI.
9. Define behavior on exhaustion (drop, degrade, safe stop) and test it.
10. Document ownership and lifetime of every buffer shared between threads.

### Common Pitfalls

1. **Allocation on first use.** Lazy initialization inside the RT loop (function-local statics with non-trivial construction, first-call `std::vector` growth) moves cost into the loop. Local statics also take a guard lock on first initialization.
2. **Resource exhaustion cascades.** Pools that silently fall back to the heap defeat the purpose. Fail explicitly.
3. **`std::function` and lambdas stored in containers.** Captures larger than the small buffer heap-allocate, and this is implementation-defined.
4. **Mutex on both sides.** A real-time thread taking a mutex that a non-RT thread holds inherits that thread's scheduling delays. Priority-inheritance mutexes (`PTHREAD_PRIO_INHERIT`) mitigate but do not remove the problem.
5. **Assuming `reserve` prevents all growth.** `push_back` beyond capacity reallocates, and `insert` in the middle moves elements. Enforce limits explicitly.
6. **Logging in the loop.** `printf`, `std::cout`, and ROS logging macros can allocate, format, and lock.
7. **Ignoring the kernel.** Page faults, swap, CPU frequency scaling, SMT sibling interference, and interrupts on the RT core can dominate user-space effects. Behavior varies by kernel configuration and hardware.
8. **Over-aligning or over-padding.** Excessive padding wastes cache capacity. Apply it only to measured contention points.
9. **Premature custom allocators.** A bespoke allocator adds maintenance and bug risk. Use `std::pmr`, Boost containers, or ETL first, and write custom code when measurements justify it.
10. **Benchmarking artifacts.** A compiler may eliminate benchmarked code, and a warm microbenchmark may not reflect cold-cache behavior in the real system.

**Conclusion**

Performance-aware C++ for robotics is largely the practice of making time and memory behavior predictable. Separate a non-real-time initialization phase from a zero-allocation steady state. Choose containers and allocators (preallocated vectors, fixed-capacity types, `std::pmr` arenas, pools) so that failure modes are explicit rather than hidden. Prevent kernel-level surprises with locked and pre-faulted memory, scheduling policy, and CPU isolation. Exchange data across the real-time boundary with wait-free structures. Finally, validate with measurements on target hardware, focusing on tail latency and jitter, since a robot's safety depends on its worst cycle rather than its average one.

**Related Topics**

- `std::pmr` resource design and custom `memory_resource` implementations
- RealtimeSanitizer (RTSan) and annotation-based real-time verification
- Lock-free algorithms: triple buffers, seqlocks, MPMC queues, memory ordering
- `PREEMPT_RT` kernel configuration, CPU isolation, and IRQ affinity
- `ros2_control` real-time loop design and real-time-safe ROS 2 executors and allocators
- SIMD programming and auto-vectorization (Eigen, xsimd, `std::simd`)
- TLSF and other bounded-time allocators
- NUMA-aware allocation and huge pages (`MAP_HUGETLB`, transparent huge pages)
- Static analysis and coding standards for real-time C++ (MISRA C++, AUTOSAR C++14, High Integrity C++)
- Cache-aware data structures and profiling with `perf c2c`
- `std::expected` and exception-free error handling patterns
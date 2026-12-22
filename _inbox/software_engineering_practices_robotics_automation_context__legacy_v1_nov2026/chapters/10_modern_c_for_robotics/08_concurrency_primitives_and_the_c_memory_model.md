## Concurrency Primitives and the C++ Memory Model


### Overview

Robotics software is inherently concurrent: a control thread runs at a fixed rate, sensor drivers deliver data asynchronously, planners run in the background, and logging and networking threads consume results. Correct communication among these threads depends on two things: the **concurrency primitives** that C++ provides (threads, mutexes, condition variables, atomics, futures, and the C++20 synchronization additions), and the **C++ memory model**, which defines what values a thread may observe when another thread has written to shared memory. Without the memory model, neither the compiler nor the CPU is obliged to make writes visible in program order, so unsynchronized sharing yields undefined behavior.

**Key Points**

- A **data race** (two threads access the same non-atomic memory location, at least one writes, with no happens-before ordering) is undefined behavior. It is not merely a "stale value" problem.
- The memory model is defined in terms of **sequenced-before**, **synchronizes-with**, and **happens-before** relations, not in terms of hardware fences.
- `std::mutex` and friends provide mutual exclusion and also establish happens-before edges (unlock synchronizes with the next lock).
- `std::atomic<T>` provides indivisible operations with a selectable **memory order**. The default, `memory_order_seq_cst`, is the easiest to reason about. Weaker orders (`acquire`, `release`, `relaxed`) can reduce cost but demand careful proofs.
- `volatile` is not a synchronization mechanism in C++. It does not prevent data races or provide ordering between threads.
- Lock-free does not mean wait-free, and neither means real-time. Real-time control threads need bounded, analyzable blocking behavior, which standard mutexes on a general-purpose OS do not guarantee (priority inversion is the classic hazard).
- Behavior described here follows the ISO C++ standard. Actual performance, lock-freedom of specific atomic types, and scheduling behavior vary by compiler, standard library, CPU architecture, and operating system, so measure on the target.

### Concurrency Building Blocks Across Standards

| Standard | Facilities added |
| --- | --- |
| C++11 | Memory model, `std::thread`, `std::mutex`, `std::lock_guard`, `std::unique_lock`, `std::condition_variable`, `std::atomic`, `std::future`/`std::promise`/`std::async`, `thread_local` |
| C++14 | `std::shared_timed_mutex`, `std::shared_lock` |
| C++17 | `std::scoped_lock`, `std::shared_mutex`, parallel algorithm execution policies, `std::hardware_destructive_interference_size` (where implemented) |
| C++20 | `std::jthread`, `std::stop_token`, `std::latch`, `std::barrier`, `std::counting_semaphore`, atomic `wait`/`notify`, `std::atomic_ref`, `std::atomic<std::shared_ptr<T>>`, `std::atomic_flag::test`, `std::osyncstream`, coroutines |
| C++23 | `std::atomic` refinements and library clarifications, `std::move_only_function`, `std::stacktrace` for diagnostics |

The `std::execution` sender/receiver framework is not part of C++23. It targets a later standard.

### Threads

#### `std::thread` and `std::jthread`

```cpp
#include <chrono>
#include <iostream>
#include <thread>

void controlLoop() {
    using namespace std::chrono_literals;
    auto next = std::chrono::steady_clock::now();
    for (int i = 0; i < 5; ++i) {
        std::cout << "tick " << i << '\n';
        next += 10ms;
        std::this_thread::sleep_until(next);      // absolute deadline avoids cumulative drift
    }
}

int main() {
    std::thread t(controlLoop);
    t.join();                                     // must join or detach before destruction
}
```

**Key Points**

- Destroying a joinable `std::thread` calls `std::terminate`. Always `join()` or `detach()` (detaching is rarely appropriate because the thread may outlive the data it references).
- Arguments are copied or moved into the thread's storage. Use `std::ref` to pass a reference explicitly.
- An exception escaping the thread's entry function calls `std::terminate`. Catch inside the thread and transfer failure through `std::promise` or `std::exception_ptr`.
- `std::jthread` (C++20) joins in its destructor and carries a `std::stop_source`, enabling cooperative cancellation.

```cpp
#include <chrono>
#include <thread>
#include <stop_token>

int main() {
    using namespace std::chrono_literals;
    std::jthread worker([](std::stop_token st) {
        while (!st.stop_requested()) {
            // poll sensor, process, publish
            std::this_thread::sleep_for(5ms);
        }
    });
    std::this_thread::sleep_for(100ms);
}   // ~jthread: request_stop() then join()
```

#### Thread-Local Storage and Thread Identity

`thread_local` gives each thread its own instance of a variable, useful for per-thread scratch buffers that avoid locking. Initialization and destruction ordering of thread-local objects can be subtle, and dynamic thread-local storage may allocate on first use, so initialize it before entering a real-time path.

Thread priorities, CPU affinity, and scheduling policy are not part of the C++ standard. Use platform APIs (for example, POSIX `pthread_setschedparam` and `pthread_setaffinity_np`, or `SCHED_FIFO` on Linux with PREEMPT_RT) and check the results, since permission failures are common.

### Shared Data and the Memory Model

#### Why Ordering Rules Are Needed

Compilers reorder and cache values in registers, and CPUs reorder memory operations through store buffers and out-of-order execution. Within a single thread these transformations preserve observable behavior (the **as-if** rule), but across threads they can expose surprising results. The memory model gives programmers a contract: if the program is free of data races, it behaves as if it were a sequentially consistent interleaving (for `seq_cst` operations), and weaker orderings give precisely specified weaker guarantees.

```cpp
// BROKEN: data race, undefined behavior
int data = 0;
bool ready = false;

void producer() { data = 42; ready = true; }
void consumer() {
    while (!ready) { }          // may loop forever or read stale data
    // use data
}
```

The compiler may hoist the read of `ready` out of the loop, and even without that, no ordering is guaranteed between the write to `data` and the write to `ready`. The fix is to make `ready` an atomic (or to use a mutex or condition variable).

#### The Core Relations

```mermaid
flowchart TD
    A[Operations in one thread] -->|sequenced-before| B[Program order within a thread]
    C[Atomic release store on X] -->|synchronizes-with| D[Atomic acquire load of X reading that value]
    B --> E[happens-before]
    D --> E
    C --> E
    E --> F{Conflicting non-atomic accesses ordered by happens-before?}
    F -->|Yes| G[Well-defined behavior]
    F -->|No| H[Data race: undefined behavior]
```

| Relation | Meaning |
| --- | --- |
| **Sequenced-before** | Ordering of evaluations within a single thread |
| **Synchronizes-with** | A release operation on an atomic (or mutex unlock) pairs with an acquire operation (or mutex lock) that observes it |
| **Happens-before** | The transitive combination of sequenced-before and synchronizes-with (with details for `memory_order_consume`, which compilers currently promote to `acquire`) |
| **Data race** | Conflicting accesses, at least one non-atomic write, not ordered by happens-before |
| **Modification order** | Every atomic object has a single total order of writes that all threads agree on |

If operation A happens-before operation B, then A's effects are visible to B.

### Mutual Exclusion

#### Mutex Types

| Type | Header | Use |
| --- | --- | --- |
| `std::mutex` | `<mutex>` | Basic exclusive lock, non-recursive |
| `std::recursive_mutex` | `<mutex>` | Same thread may re-lock. Often a sign of unclear design |
| `std::timed_mutex`, `std::recursive_timed_mutex` | `<mutex>` | Adds `try_lock_for` and `try_lock_until` |
| `std::shared_mutex` | `<shared_mutex>` | Many readers or one writer |
| `std::shared_timed_mutex` | `<shared_mutex>` | Shared mutex with timed operations (C++14) |

Always take locks through RAII guards so they release on every exit path, including exceptions.

| Guard | Purpose |
| --- | --- |
| `std::lock_guard` | Simple scoped lock, no unlock before scope end |
| `std::scoped_lock` (C++17) | Locks multiple mutexes together with a deadlock-avoidance algorithm |
| `std::unique_lock` | Movable, supports deferred locking, timed locking, manual unlock, and use with condition variables |
| `std::shared_lock` | Shared (reader) ownership |

```cpp
#include <mutex>
#include <vector>

class PoseBuffer {
    mutable std::mutex m_;
    std::vector<double> poses_;
public:
    void push(double p) {
        std::lock_guard lock(m_);
        poses_.push_back(p);
    }
    double latest() const {
        std::lock_guard lock(m_);
        return poses_.empty() ? 0.0 : poses_.back();
    }
};
```

#### Deadlock

Deadlock arises when threads wait on each other in a cycle. Causes include inconsistent lock ordering, calling unknown code (callbacks) while holding a lock, and waiting on a condition that requires a held lock to be released.

```cpp
#include <mutex>

struct Actuator { std::mutex m; double cmd = 0; };

void transfer(Actuator& a, Actuator& b) {
    std::scoped_lock lock(a.m, b.m);       // acquires both without deadlock
    b.cmd = a.cmd;
}
```

Mitigations:

- Use `std::scoped_lock` (or `std::lock`) for multiple mutexes.
- Establish a global lock order when acquiring in separate statements.
- Do not call callbacks or virtual functions while holding a lock, unless the contract is explicit.
- Keep critical sections short and free of blocking calls (I/O, allocation-heavy work, sleeping).
- Use `try_lock` or timed locks with a fallback where a bounded wait is required.

#### Priority Inversion

A high-priority thread blocks on a mutex held by a low-priority thread, and a medium-priority thread preempts the low-priority holder, so the high-priority thread is effectively delayed by the medium one. On real-time systems this is a well-known hazard. POSIX offers priority-inheritance mutexes (`PTHREAD_PRIO_INHERIT`), but `std::mutex` does not expose this option, and the underlying implementation is platform-dependent [Unverified for specific standard library versions]. Real-time control threads therefore commonly avoid sharing mutexes with lower-priority threads, and instead exchange data through lock-free structures or dedicated primitives.

#### Reader-Writer Locks

```cpp
#include <shared_mutex>
#include <string>
#include <unordered_map>

class ParamStore {
    mutable std::shared_mutex m_;
    std::unordered_map<std::string, double> values_;
public:
    double get(const std::string& k) const {
        std::shared_lock lock(m_);              // many readers concurrently
        auto it = values_.find(k);
        return it == values_.end() ? 0.0 : it->second;
    }
    void set(const std::string& k, double v) {
        std::unique_lock lock(m_);              // exclusive writer
        values_[k] = v;
    }
};
```

A shared mutex has higher overhead than a plain mutex and only pays off when reads dominate and critical sections are long enough to amortize it [Inference: benchmark on your workload]. Writer starvation behavior is implementation-defined.

### Condition Variables

A condition variable lets a thread sleep until another thread signals that some predicate has become true. Always pair it with a mutex and a predicate.

```cpp
#include <condition_variable>
#include <mutex>
#include <optional>
#include <queue>

template <typename T>
class BlockingQueue {
    std::mutex m_;
    std::condition_variable cv_;
    std::queue<T> q_;
    bool closed_ = false;
public:
    void push(T v) {
        {
            std::lock_guard lock(m_);
            q_.push(std::move(v));
        }
        cv_.notify_one();                       // notify outside the lock to avoid waking into a held mutex
    }
    void close() {
        { std::lock_guard lock(m_); closed_ = true; }
        cv_.notify_all();
    }
    std::optional<T> pop() {
        std::unique_lock lock(m_);
        cv_.wait(lock, [this] { return !q_.empty() || closed_; });   // predicate handles spurious wakeups
        if (q_.empty()) return std::nullopt;    // closed and drained
        T v = std::move(q_.front());
        q_.pop();
        return v;
    }
};
```

**Key Points**

- **Spurious wakeups** can occur, so always wait with a predicate (or loop on the condition).
- **Lost wakeups** occur if the state change is not made under the same mutex the waiter uses to test the predicate, or if the notification precedes the wait and the predicate is not re-checked.
- The predicate variable itself, even if atomic, must be modified under the mutex used by the waiter to avoid a race between the check and the sleep.
- Use `wait_for` or `wait_until` (with a monotonic clock such as `std::chrono::steady_clock`) to bound waiting.
- `std::condition_variable_any` works with any lock type, and C++20 adds overloads taking `std::stop_token`.

### C++20 Synchronization Primitives

| Primitive | Purpose |
| --- | --- |
| `std::latch` | One-shot countdown. Threads wait until the counter reaches zero |
| `std::barrier` | Reusable phase synchronization with an optional completion function |
| `std::counting_semaphore`, `std::binary_semaphore` | Permit counting, useful for signaling and bounded resources |
| `std::atomic::wait` / `notify_one` / `notify_all` | Block until an atomic value changes, without a separate mutex and condition variable |

```cpp
#include <barrier>
#include <latch>
#include <semaphore>
#include <thread>
#include <vector>

int main() {
    constexpr int kWorkers = 4;

    std::latch ready(kWorkers);                          // one-shot "all initialized" signal
    std::barrier sync(kWorkers, [] () noexcept { /* runs once per phase, e.g., swap buffers */ });
    std::binary_semaphore frameReady(0);

    std::vector<std::jthread> pool;
    for (int i = 0; i < kWorkers; ++i) {
        pool.emplace_back([&] {
            // ... initialize ...
            ready.count_down();
            ready.wait();                                // all workers start together
            for (int phase = 0; phase < 3; ++phase) {
                // ... compute this phase's slice ...
                sync.arrive_and_wait();                  // all finish phase before next begins
            }
        });
    }
    frameReady.release();                                // e.g., a producer signals a consumer
}
```

Semaphores and `atomic::wait` are generally cheaper than mutex-plus-condition-variable for simple signaling, but their real-time properties depend on the implementation (many use futex-like OS primitives) [Unverified for specific platforms].

### Atomics

#### `std::atomic<T>` Basics

An atomic object supports operations that are indivisible with respect to other threads. `std::atomic<T>` requires `T` to be trivially copyable. Integral, pointer, and floating-point (C++20 adds fetch operations) specializations exist. Check `is_lock_free()` (or the compile-time `is_always_lock_free`) for whether the type uses hardware atomics or an internal lock, since a locked atomic can block and is unsuitable for real-time or signal-handler use.

| Operation | Description |
| --- | --- |
| `load`, `store` | Read and write with a memory order |
| `exchange` | Atomically replace and return the old value |
| `compare_exchange_weak` / `_strong` | Conditional update: succeeds only if the current value equals `expected` |
| `fetch_add`, `fetch_sub`, `fetch_and`, `fetch_or`, `fetch_xor` | Read-modify-write arithmetic and bitwise operations |
| `wait`, `notify_one`, `notify_all` (C++20) | Blocking wait for change |

```cpp
#include <atomic>
#include <cstdint>
#include <iostream>
#include <thread>
#include <vector>

int main() {
    std::atomic<std::uint64_t> counter{0};
    std::vector<std::jthread> ts;
    for (int i = 0; i < 4; ++i)
        ts.emplace_back([&] { for (int k = 0; k < 100000; ++k) counter.fetch_add(1, std::memory_order_relaxed); });
    ts.clear();                                          // joins all threads
    std::cout << counter.load() << '\n';
}
```

**Output**



```
400000
```

A relaxed increment is sufficient here because only the final total matters, and joining the threads provides the happens-before edge that makes the result visible to the main thread.

#### Memory Orders

| Order | Guarantee |
| --- | --- |
| `memory_order_relaxed` | Atomicity only. No ordering with other memory operations |
| `memory_order_acquire` (loads) | No later reads or writes in this thread are reordered before the load. Pairs with a release |
| `memory_order_release` (stores) | No earlier reads or writes in this thread are reordered after the store. Pairs with an acquire |
| `memory_order_acq_rel` (read-modify-write) | Both acquire and release semantics |
| `memory_order_seq_cst` (default) | Acquire/release semantics plus a single global total order of all `seq_cst` operations |
| `memory_order_consume` | Data-dependency ordering. Discouraged: the standard has deprecated relying on it, and implementations treat it as `acquire` |

#### Release-Acquire Publication

```cpp
#include <atomic>
#include <thread>

int payload = 0;                       // plain, non-atomic
std::atomic<bool> ready{false};

void producer() {
    payload = 42;                                          // (1)
    ready.store(true, std::memory_order_release);          // (2) publishes everything before it
}

void consumer() {
    while (!ready.load(std::memory_order_acquire)) { }     // (3) synchronizes-with (2) once it reads true
    // (4) payload is guaranteed to be 42 here: (1) happens-before (4)
    int v = payload;
    (void)v;
}
```

If the acquire load reads the value written by the release store, the store synchronizes-with the load. Everything the producer wrote before the release becomes visible to the consumer after the acquire, so the plain `payload` access is race-free.

#### Litmus Test: Why Sequential Consistency Matters

```cpp
// Two threads, x and y start at 0, r1 and r2 are thread-local results
// Thread A                          Thread B
// x.store(1, seq_cst);              y.store(1, seq_cst);
// r1 = y.load(seq_cst);             r2 = x.load(seq_cst);
```

With `seq_cst`, the outcome `r1 == 0 && r2 == 0` is impossible, because all four operations fit into one global order and at least one store precedes the other thread's load. With `relaxed` or with release/acquire alone, that outcome is permitted, which is the store-buffer behavior seen on x86 and many other CPUs. This is why weaker orderings require proofs, and why `seq_cst` is the default.

#### Compare-and-Swap Loops

```cpp
#include <atomic>

// Atomically raise a shared maximum (for example, a peak latency)
void updateMax(std::atomic<double>& peak, double sample) {
    double cur = peak.load(std::memory_order_relaxed);
    while (sample > cur &&
           !peak.compare_exchange_weak(cur, sample,
                                        std::memory_order_relaxed,
                                        std::memory_order_relaxed)) {
        // on failure, `cur` was reloaded with the current value: loop re-tests
    }
}
```

`compare_exchange_weak` may fail spuriously, which is acceptable inside a loop and can be cheaper on some architectures. Use `_strong` when not looping.

#### The ABA Problem

A CAS-based algorithm can be fooled when a location changes from value A to B and back to A, so the CAS succeeds although the structure changed underneath. Lock-free stacks and queues based on raw pointers are the classic victims. Mitigations include tagged (versioned) pointers, hazard pointers, epoch-based reclamation, and RCU-style schemes. Lock-free memory reclamation is subtle, so prefer vetted libraries over hand-rolled structures [Unverified: verify current library maintenance status].

#### Fences

`std::atomic_thread_fence(order)` applies ordering without an associated atomic object. Prefer ordering on the atomic operations themselves, since fences are harder to reason about and can be stronger than needed. `std::atomic_signal_fence` orders operations between a thread and a signal handler on the same thread.

#### Cache Effects: False Sharing

Distinct variables that share a cache line cause coherence traffic when different threads write them, even though they are logically independent.

```cpp
#include <atomic>
#include <cstddef>
#include <new>

#ifdef __cpp_lib_hardware_interference_size
inline constexpr std::size_t kLine = std::hardware_destructive_interference_size;
#else
inline constexpr std::size_t kLine = 64;                 // common value, verify for your target
#endif

struct alignas(kLine) PaddedCounter {
    std::atomic<std::uint64_t> value{0};
};

PaddedCounter perThread[8];                              // each counter on its own cache line
```

Some compilers warn about using `hardware_destructive_interference_size` in headers because its value can differ across compilation flags. Measure before adding padding, since it also increases memory use.

### Futures, Promises, and Async

```cpp
#include <future>
#include <iostream>
#include <numeric>
#include <vector>

double heavyPlan(const std::vector<double>& v) {
    return std::accumulate(v.begin(), v.end(), 0.0);
}

int main() {
    std::vector<double> data(1000, 1.0);

    // std::async may run the task on another thread (launch::async) or defer it
    auto f = std::async(std::launch::async, heavyPlan, std::cref(data));

    // std::promise / std::future for manual hand-off
    std::promise<int> p;
    auto fut = p.get_future();
    std::thread t([&p] { p.set_value(7); });

    std::cout << f.get() << ' ' << fut.get() << '\n';
    t.join();
}
```

**Output**



```
1000 7
```

**Key Points**

- Always specify `std::launch::async` when you need concurrency. The default policy lets the implementation defer execution until `get()`.
- The destructor of a future returned from `std::async` (with `launch::async`) blocks until the task completes, which can surprise callers who discard the returned future.
- Futures propagate exceptions: `get()` rethrows an exception stored by the task.
- `std::shared_future` allows multiple consumers, and `std::packaged_task` wraps a callable so its result flows into a future.
- `std::async` and futures typically allocate shared state, so avoid them on real-time paths. Thread pools and lock-free queues are more predictable.

### Lock-Free Patterns for Robotics

#### Single-Producer Single-Consumer Ring Buffer

The most common real-time structure passes data from a real-time thread to a lower-priority thread (logging, telemetry) without locks.

```cpp
#include <array>
#include <atomic>
#include <cstddef>
#include <optional>

template <typename T, std::size_t N>
class SpscRing {
    static_assert(N >= 2, "capacity must be at least 2");
    std::array<T, N> buf_{};
    alignas(64) std::atomic<std::size_t> head_{0};       // written by producer only
    alignas(64) std::atomic<std::size_t> tail_{0};       // written by consumer only
public:
    bool push(const T& v) {                              // producer thread only
        const auto h = head_.load(std::memory_order_relaxed);
        const auto next = (h + 1) % N;
        if (next == tail_.load(std::memory_order_acquire)) return false;   // full
        buf_[h] = v;
        head_.store(next, std::memory_order_release);    // publish the element
        return true;
    }
    std::optional<T> pop() {                             // consumer thread only
        const auto t = tail_.load(std::memory_order_relaxed);
        if (t == head_.load(std::memory_order_acquire)) return std::nullopt;   // empty
        T v = buf_[t];
        tail_.store((t + 1) % N, std::memory_order_release);   // free the slot
        return v;
    }
};
```

**Key Points**

- The design is correct only for exactly one producer thread and one consumer thread. Multiple producers or consumers require a different algorithm.
- The release store on `head_` publishes the element written before it, and the consumer's acquire load of `head_` makes it visible. The same pairing applies in reverse for `tail_` when freeing slots.
- One slot is sacrificed to distinguish full from empty, so usable capacity is `N - 1`.
- `T` should be trivially copyable, or at least have a non-throwing, non-allocating copy, for real-time use.
- The producer never blocks. When the buffer is full, it must decide whether to drop data, overwrite, or count the overflow.

#### Triple Buffering and Latest-Value Exchange

For "latest sample wins" data such as commanded setpoints, hand-off through an atomic pointer or index to preallocated buffers avoids both locks and copies of large data:

```cpp
#include <array>
#include <atomic>
#include <cstdint>

struct Frame { double joint[6]; std::uint64_t stampNs; };

class LatestFrame {
    std::array<Frame, 3> slots_{};
    std::atomic<int> latest_{-1};                        // index of newest published slot, -1 if none
    int writing_ = 0;                                    // producer-owned
public:
    // Producer: fill slots_[writing_] first, then publish
    Frame& writeSlot() { return slots_[writing_]; }
    void publish() {
        latest_.store(writing_, std::memory_order_release);
        writing_ = (writing_ + 1) % 3;                   // simplified: full protocols also track the reader's slot
    }
    // Consumer: copy out the newest frame (small struct)
    bool read(Frame& out) const {
        const int i = latest_.load(std::memory_order_acquire);
        if (i < 0) return false;
        out = slots_[i];                                 // may race if the producer wraps onto slot i during the copy
        return true;
    }
};
```

This sketch is deliberately simplified. As written, a slow reader can race with a producer that wraps around to the slot being read, so correct triple-buffer or seqlock protocols add a reader-claim indicator or a sequence counter that lets the reader detect and retry a torn read. Use a proven implementation for production.

#### Seqlock for Small, Frequently Updated State

A seqlock lets one writer update a small structure while readers copy it and retry if a write overlapped.

```cpp
#include <atomic>
#include <cstdint>

struct Pose { double x, y, theta; };

class SeqLockPose {
    std::atomic<std::uint32_t> seq_{0};                  // odd while a write is in progress
    // Each field is atomic to avoid a formal data race on the copy
    std::atomic<double> x_{0}, y_{0}, th_{0};
public:
    void write(const Pose& p) {                          // single writer
        auto s = seq_.load(std::memory_order_relaxed);
        seq_.store(s + 1, std::memory_order_relaxed);
        std::atomic_thread_fence(std::memory_order_release);
        x_.store(p.x, std::memory_order_relaxed);
        y_.store(p.y, std::memory_order_relaxed);
        th_.store(p.theta, std::memory_order_relaxed);
        seq_.store(s + 2, std::memory_order_release);
    }
    Pose read() const {
        Pose p;
        std::uint32_t s0, s1;
        do {
            s0 = seq_.load(std::memory_order_acquire);
            p.x = x_.load(std::memory_order_relaxed);
            p.y = y_.load(std::memory_order_relaxed);
            p.theta = th_.load(std::memory_order_relaxed);
            std::atomic_thread_fence(std::memory_order_acquire);
            s1 = seq_.load(std::memory_order_relaxed);
        } while ((s0 & 1u) || s0 != s1);                 // retry if a write was in progress or occurred
        return p;
    }
};
```

Writing the fields as individual atomics avoids the formal data race that a plain struct copy would create during an overlapping write. A reader can retry indefinitely if the writer is very busy, so readers are lock-free but not wait-free. Verify the ordering on your target architecture and with ThreadSanitizer before use.

#### Publishing Immutable Snapshots

For larger data (maps, plans), build a new immutable object and swap a pointer:

```cpp
#include <atomic>
#include <memory>

struct Plan { /* large, immutable once published */ };

std::atomic<std::shared_ptr<const Plan>> gPlan;          // C++20; library support and lock-freedom vary

void publishPlan(std::shared_ptr<const Plan> p) { gPlan.store(std::move(p)); }
std::shared_ptr<const Plan> currentPlan() { return gPlan.load(); }
```

`std::atomic<std::shared_ptr<T>>` is not required to be lock-free, and implementations commonly use an internal lock. Where that matters, protect a plain `shared_ptr` with a short mutex, or use a hazard-pointer or RCU library. The last reference to an old plan is released on whichever thread drops it, which may run a large destructor in a latency-sensitive thread, so consider handing retired objects to a non-real-time thread for destruction.

### Concurrency Design Patterns

```mermaid
flowchart LR
    S1[Sensor driver thread] -->|SPSC ring or latest-value slot| C[Real-time control thread]
    S2[IMU interrupt or thread] -->|SPSC ring| C
    C -->|SPSC ring| L[Logger thread]
    C -->|latest-value setpoint| A[Actuator interface]
    P[Planner thread] -->|immutable snapshot swap| C
    N[Network thread] -->|BlockingQueue with mutex and condvar| P
```

| Pattern | Use | Primitive |
| --- | --- | --- |
| Producer-consumer with blocking | Non-real-time pipeline stages | Mutex, condition variable, or semaphore |
| Lock-free hand-off from real-time thread | Logging, telemetry | SPSC ring buffer |
| Latest-value exchange | Setpoints, poses | Atomic index/pointer, seqlock, triple buffer |
| Immutable snapshot publication | Plans, maps, parameters | `shared_ptr<const T>` swap under a short lock or atomic |
| Thread pool with task queue | Perception, parallel planning | Queue plus worker `jthread`s |
| Fork-join phases | Parallel per-frame processing | `std::barrier`, `std::latch` |
| Actor or message-passing | Isolating state per thread | Queue per thread, ownership by move |
| Cooperative cancellation | Clean shutdown | `std::stop_token`, `std::jthread` |

Prefer designs where each mutable object has a single owning thread and other threads communicate by messages or immutable snapshots. This reduces the surface where locks and memory-ordering reasoning are needed.

### Real-Time Considerations

- **Bounded blocking.** A control thread should not wait on locks that non-real-time threads hold, and should not perform unbounded operations (allocation, I/O, logging with formatting).
- **Avoid dynamic allocation** in the loop. Allocators may take internal locks, and allocation time is unbounded on general-purpose allocators. Preallocate and use pools or `std::pmr` monotonic resources.
- **Pin and prioritize.** Use `SCHED_FIFO` and CPU affinity on Linux, isolate cores where possible, and lock memory (`mlockall`) to avoid page-fault latency. These are platform features outside the C++ standard.
- **Timing source.** Use `std::chrono::steady_clock` and absolute deadlines (`sleep_until`) for periodic loops. `system_clock` can jump.
- **Measure jitter.** Use tools such as `cyclictest` on Linux to characterize scheduling latency of the platform.
- **Lock-free is not automatically real-time.** CAS loops can retry unboundedly under contention, and lock-free structures may still allocate or free memory. Wait-free algorithms bound each operation's steps, and SPSC ring buffers are the common practical choice.
- **Signal handlers and interrupts.** Only lock-free atomics (and `volatile std::sig_atomic_t`) are safe to touch from an asynchronous signal handler. Do not lock mutexes or allocate there.

### Diagnosing Concurrency Bugs

| Tool | Detects |
| --- | --- |
| ThreadSanitizer (`-fsanitize=thread`) | Data races, some lock-order inversions, misuse of primitives |
| Helgrind / DRD (Valgrind) | Data races and lock-order problems, without recompilation, with heavy slowdown |
| AddressSanitizer | Use-after-free that often accompanies races and lifetime errors |
| Clang Thread Safety Analysis (`-Wthread-safety` with annotations such as `GUARDED_BY`) | Static checking of lock discipline |
| Stress tests with random delays and many iterations | Timing-dependent bugs |
| Model checkers and exhaustive testers (for example, CDSChecker, Relacy, GenMC) | Weak-memory-model bugs in lock-free code [Unverified: verify current tool status] |
| Logging with timestamps and thread IDs (`std::osyncstream` for unmixed output) | Reconstructing interleavings |

ThreadSanitizer cannot be combined with AddressSanitizer in the same build, and it slows execution and increases memory use, so run it in CI and simulation rather than on production robots. Absence of reports is not a proof of correctness, because it only observes the executions that occurred.

Clang thread-safety annotation example:

```cpp
#include <mutex>

class __attribute__((capability("mutex"))) Mutex {
    std::mutex m_;
public:
    void lock() __attribute__((acquire_capability())) { m_.lock(); }
    void unlock() __attribute__((release_capability())) { m_.unlock(); }
};

class Counter {
    Mutex m_;
    int value_ __attribute__((guarded_by(m_))) = 0;
public:
    void inc() { m_.lock(); ++value_; m_.unlock(); }     // accessing value_ without the lock triggers a warning
};
```

### Common Pitfalls

| Pitfall | Consequence | Fix |
| --- | --- | --- |
| Sharing non-atomic variables without synchronization | Data race, undefined behavior | Mutex, atomic, or ownership transfer |
| Using `volatile` for thread communication | No atomicity or ordering | Use `std::atomic` |
| Waiting on a condition variable without a predicate | Spurious or lost wakeups | Use `wait(lock, predicate)` |
| Modifying the predicate without holding the mutex | Lost wakeup | Change the state under the same mutex |
| Inconsistent lock ordering | Deadlock | `std::scoped_lock`, global ordering |
| Calling callbacks while holding a lock | Deadlock or reentrancy bugs | Copy the callback list, unlock, then call |
| Holding a lock across blocking I/O or sleeps | Priority inversion and latency spikes | Minimize critical sections |
| Destroying a joinable `std::thread` | `std::terminate` | Use `std::jthread` or join explicitly |
| Passing references to thread arguments without `std::ref`, or dangling references to locals | Copies unexpectedly, or use-after-free | Use `std::ref` deliberately and ensure lifetimes |
| Detached threads referencing destroyed objects | Use-after-free | Prefer join, or own the state in a `shared_ptr` |
| Assuming `std::async` runs concurrently by default | Deferred, sequential execution | Pass `std::launch::async` |
| Discarding a `std::async` future | Blocking destructor serializes work | Store the future |
| Relaxed ordering used to publish non-atomic data | Readers see uninitialized data | Use release/acquire |
| Assuming `std::atomic<T>` is lock-free for large `T` | Hidden locks in real-time or signal contexts | Check `is_always_lock_free` |
| ABA in lock-free pointer structures | Corruption | Tagged pointers, hazard pointers, epoch reclamation |
| False sharing between per-thread counters | Poor scaling | Align to cache lines |
| Using `system_clock` for timeouts | Jumps break timing | Use `steady_clock` |
| Recursive locking to paper over design | Hidden invariants broken | Restructure so locks are not re-entered |
| Double-checked locking with plain variables | Data race | Use `std::call_once`, function-local statics, or atomics |
| Locking inside signal handlers | Deadlock | Restrict to lock-free atomics and `sig_atomic_t` |
| Memory-order reasoning without testing on weak architectures | x86 hides bugs that appear on ARM | Test on ARM and use TSan and model checkers |

### Best Practices Checklist

1. Prefer designs with single ownership and message passing, and share only immutable data or data protected by clearly documented synchronization.
2. Use RAII lock guards (`std::scoped_lock`, `std::lock_guard`, `std::unique_lock`) and never lock and unlock manually across complex control flow.
3. Always wait on condition variables with predicates, and modify the predicate under the associated mutex.
4. Default to `std::jthread` and `std::stop_token` for thread lifetime and cancellation.
5. Use `memory_order_seq_cst` (the default) unless profiling shows a bottleneck and you can justify a weaker order with a happens-before argument.
6. Use release/acquire pairs for publication, and relaxed only for independent counters and statistics.
7. Do not use `volatile` for inter-thread communication.
8. Keep critical sections short, and do not call unknown code or block while holding a lock.
9. Keep real-time threads free of unbounded blocking, allocation, and formatting. Hand data to lower-priority threads through SPSC rings or latest-value exchanges.
10. Check `is_always_lock_free` for atomics used in real-time or signal contexts.
11. Prefer vetted lock-free libraries for anything beyond SPSC rings and simple flags, and design for ABA and memory reclamation.
12. Use `steady_clock` and absolute deadlines for periodic loops.
13. Align independently written hot variables to separate cache lines where profiling shows contention.
14. Run ThreadSanitizer and static thread-safety analysis in CI, and test on weakly ordered architectures (ARM) as well as x86.
15. Document, for each shared object, which threads access it and which mechanism protects it.

### Conclusion

C++ concurrency rests on a formal memory model in which correct programs are those free of data races, with visibility and ordering established through happens-before relations created by mutexes, condition variables, and atomic operations. For robotics, the practical guidance is to keep shared mutable state to a minimum, use mutexes and condition variables in non-real-time stages, use `std::jthread` and stop tokens for lifecycle management, and confine lock-free techniques (SPSC rings, latest-value slots, immutable snapshot swaps) to the boundary between real-time and non-real-time threads. Weaker memory orders offer performance but demand rigorous reasoning and testing on weakly ordered hardware. Sanitizers, static analysis, and careful documentation of thread ownership turn these rules into a maintainable design.

**Related Topics**

- Real-time Linux (PREEMPT_RT), scheduling policies, and priority inheritance
- Lock-free data structures and safe memory reclamation (hazard pointers, epoch-based reclamation, RCU)
- Thread pools, executors, and task-based parallelism
- C++20 coroutines and asynchronous device I/O
- `std::atomic_ref` and atomic operations on shared memory
- ThreadSanitizer and Clang thread-safety analysis in CI
- Weak memory models on ARM and RISC-V versus x86 (TSO)
- Cache coherence, false sharing, and NUMA effects
- Inter-process shared memory and lock-free IPC for robotics middleware
- `std::pmr` and allocation-free real-time design
- Executor frameworks and `std::execution` (C++26 preview)
- Model checking and stress testing of concurrent code
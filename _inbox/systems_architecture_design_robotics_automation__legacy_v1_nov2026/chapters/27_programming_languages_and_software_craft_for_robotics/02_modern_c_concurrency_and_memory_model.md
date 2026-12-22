## Modern C++ Concurrency and Memory Model


### Overview

Robotic software is concurrent by nature: sensor drivers deliver data on their own schedule, control loops run at fixed rates, planners compute for variable durations, and logging and networking must never disturb actuation. The C++ memory model (introduced in C++11) defines what concurrent programs mean. It specifies which values a read may observe, which reorderings a compiler or CPU may perform, and which programs have undefined behavior (UB).

| Concern | C++ facility | Robotics relevance |
| --- | --- | --- |
| Threads of execution | `std::thread`, `std::jthread`, `std::async`, native `pthread` | Control, estimation, perception, I/O threads |
| Mutual exclusion | `std::mutex`, `std::shared_mutex`, `std::scoped_lock` | Protecting shared configuration and non-real-time state |
| Waiting and signaling | `std::condition_variable`, `std::latch`, `std::barrier`, `std::counting_semaphore`, atomic `wait`/`notify` | Startup synchronization, worker pools |
| Lock-free communication | `std::atomic<T>`, memory orders, fences | Real-time to non-real-time handoff |
| Asynchronous results | `std::future`, `std::promise`, `std::packaged_task` | One-shot results from planners |
| Cancellation | `std::stop_token`, `std::stop_source` | Orderly shutdown and preemptible planning |
| Task-based parallelism | Parallel algorithms (`std::execution` policies), senders/receivers (C++26) | Perception batch processing |
| Coroutines | `co_await`, `co_yield` (C++20) | Asynchronous I/O and behavior sequencing |

**Key Points**

- A data race (two threads access the same non-atomic memory location, at least one writes, with no happens-before ordering between them) is undefined behavior. It is not merely "a stale value".
- Correctness is defined by the happens-before relation, not by wall-clock order or by what appears to work on x86.
- Mutexes provide ordering as well as exclusion, but they are generally unsuitable inside a hard real-time loop because of blocking and priority inversion.
- Atomics with the right memory orders enable wait-free or lock-free handoff, but weaker-than-default orders must be justified and tested on the target architecture.
- Compiler, standard library, kernel, and CPU architecture affect observed behavior (especially performance). The memory model's guarantees, however, are portable. Verify performance claims on the target hardware.

---

### The Abstract Machine and Why a Memory Model Exists

Compilers reorder, merge, and eliminate memory operations. CPUs add store buffers, speculative execution, and out-of-order completion. Without a contract, correct multithreaded code could not be written portably. The C++ memory model gives the contract in terms of an abstract machine:

- A **memory location** is a scalar object (or a maximal sequence of adjacent non-zero-width bit-fields). Distinct memory locations can be accessed by different threads without interference.
- An **evaluation** has side effects (modifications) and value computations.
- The standard defines relations over evaluations that determine which program executions are valid.

**Example:** why unsynchronized code fails even on a simple pattern.

```cpp
int payload = 0;
bool ready = false;          // plain bool: NOT safe

void producer() {
  payload = 42;
  ready = true;              // compiler or CPU may reorder these two stores
}

void consumer() {
  while (!ready) {}          // compiler may hoist the load out of the loop (infinite loop)
  int x = payload;           // may read 0
}
```

This program has a data race on both variables, so its behavior is undefined. Making `ready` an atomic with release/acquire ordering (shown later) both removes the race and guarantees that `payload` is visible.

---

### Core Relations

| Relation | Meaning |
| --- | --- |
| Sequenced-before | Ordering of evaluations within a single thread (mostly program order, with some unsequenced cases such as function argument evaluation) |
| Synchronizes-with | A release operation on an atomic synchronizes with an acquire operation that reads the value written by it (or by a later write in its release sequence). Also created by mutex unlock/lock, thread start/join, and similar |
| Inter-thread happens-before | Sequences of sequenced-before and synchronizes-with edges across threads |
| Happens-before | If A happens-before B, A's effects are visible to B. Two conflicting accesses without a happens-before relationship in either direction constitute a data race |
| Modification order | For each individual atomic object, a single total order of all writes to it, agreed on by all threads |

```mermaid
flowchart LR
    subgraph T1["Thread 1: producer"]
        A1["payload = 42"] -->|"sequenced-before"| A2["ready.store(true, release)"]
    end
    subgraph T2["Thread 2: consumer"]
        B1["ready.load(acquire) returns true"] -->|"sequenced-before"| B2["read payload"]
    end
    A2 -->|"synchronizes-with"| B1
    A1 -. "therefore happens-before" .-> B2
```

---

### Threads and Lifetime

#### std::thread and std::jthread

`std::thread` terminates the program (`std::terminate`) if destroyed while joinable. `std::jthread` (C++20) joins automatically in its destructor and carries a `std::stop_source`, which removes a whole class of shutdown bugs.

**Example**

```cpp
#include <chrono>
#include <iostream>
#include <stop_token>
#include <thread>

void worker(std::stop_token st, int id) {
  while (!st.stop_requested()) {
    // ... bounded unit of work ...
    std::this_thread::sleep_for(std::chrono::milliseconds(10));
  }
  std::cout << "worker " << id << " stopping\n";
}

int main() {
  std::jthread a(worker, 1);     // the stop_token is passed automatically as first argument
  std::jthread b(worker, 2);
  std::this_thread::sleep_for(std::chrono::milliseconds(50));
  // Destructors: request_stop() then join(), in reverse order of construction.
}
```

**Output**

Illustrative. Output order of the final two lines can vary because the two threads stop concurrently:

```text
worker 2 stopping
worker 1 stopping
```

#### Argument Passing and Lifetime Hazards

- Arguments to `std::thread` and `std::jthread` are copied or moved into thread-owned storage. Use `std::ref` to pass references explicitly, and ensure the referent outlives the thread.
- Never capture locals by reference in a lambda that outlives the enclosing scope.
- Exceptions escaping a thread's top-level function call `std::terminate`. Catch at the thread boundary and convert to a status or `std::exception_ptr`.

#### Thread Configuration Beyond the Standard

The standard offers no portable API for scheduling policy, priority, CPU affinity, or stack size. Robotics code uses `native_handle()` with POSIX calls, or `pthread_attr_t` before creation. Setting `SCHED_FIFO` priority and affinity on an already running `std::thread` is possible:

```cpp
#include <pthread.h>
#include <sched.h>
#include <thread>

bool set_rt(std::thread& t, int prio, int cpu) {
  sched_param sp{};
  sp.sched_priority = prio;
  if (pthread_setschedparam(t.native_handle(), SCHED_FIFO, &sp) != 0) return false;

  cpu_set_t set;
  CPU_ZERO(&set);
  CPU_SET(cpu, &set);
  return pthread_setaffinity_np(t.native_handle(), sizeof(set), &set) == 0;
}
```

This needs `CAP_SYS_NICE` or an adequate `RLIMIT_RTPRIO`. Newly created threads inherit the creator's scheduling attributes by default, so threads spawned by a `SCHED_FIFO` thread are themselves real-time unless configured otherwise.

---

### Mutual Exclusion

#### Mutex Types and RAII Guards

| Type | Purpose | Notes |
| --- | --- | --- |
| `std::mutex` | Basic non-recursive exclusive lock | Smallest and fastest; no priority-inheritance guarantee |
| `std::recursive_mutex` | Same thread may lock repeatedly | Usually a design smell; masks lock-structure problems |
| `std::timed_mutex` | Adds `try_lock_for`/`try_lock_until` | Allows bounded waiting |
| `std::shared_mutex` | Many readers or one writer | Writer starvation behavior is implementation-defined |
| `std::lock_guard` | Scoped lock, single mutex | Simple and minimal |
| `std::scoped_lock` (C++17) | Scoped lock over multiple mutexes, deadlock-avoiding | Preferred default |
| `std::unique_lock` | Movable, deferrable, usable with condition variables | Slight overhead over `lock_guard` |
| `std::shared_lock` | Shared (reader) ownership of `shared_mutex` |  |

**Example:** deadlock avoidance when two locks must be held.

```cpp
#include <mutex>

struct Account {
  std::mutex m;
  double balance = 0.0;
};

void transfer(Account& from, Account& to, double amount) {
  // Acquires both locks with a deadlock-avoidance algorithm, regardless of argument order.
  std::scoped_lock lock(from.m, to.m);
  from.balance -= amount;
  to.balance += amount;
}
```

Without `scoped_lock`, two threads calling `transfer(a, b, ...)` and `transfer(b, a, ...)` can each hold one lock and wait for the other (deadlock). The alternative discipline is a global lock-ordering rule.

#### Condition Variables

A condition variable waits for a predicate on shared state protected by a mutex. Always wait with a predicate to handle spurious wakeups and lost notifications.

**Example:** a bounded blocking queue for non-real-time threads.

```cpp
#include <condition_variable>
#include <cstddef>
#include <deque>
#include <mutex>
#include <optional>
#include <stop_token>

template <typename T>
class BlockingQueue {
 public:
  explicit BlockingQueue(std::size_t cap) : cap_(cap) {}

  bool push(T v, std::stop_token st) {
    std::unique_lock lk(m_);
    if (!not_full_.wait(lk, st, [&] { return q_.size() < cap_; })) return false;  // stop requested
    q_.push_back(std::move(v));
    not_empty_.notify_one();
    return true;
  }

  std::optional<T> pop(std::stop_token st) {
    std::unique_lock lk(m_);
    if (!not_empty_.wait(lk, st, [&] { return !q_.empty(); })) return std::nullopt;
    T v = std::move(q_.front());
    q_.pop_front();
    not_full_.notify_one();
    return v;
  }

 private:
  std::mutex m_;
  std::condition_variable_any not_empty_, not_full_;   // _any is required for stop_token overloads
  std::deque<T> q_;
  std::size_t cap_;
};
```

The stop-token-aware `wait` overloads exist on `std::condition_variable_any` and let a `std::jthread` be cancelled while blocked.

#### Priority Inversion and Real-Time Use

Priority inversion occurs when a high-priority thread blocks on a lock held by a low-priority thread that is preempted by a medium-priority thread. Mitigation in POSIX is the priority-inheritance protocol (`PTHREAD_PRIO_INHERIT`). The standard `std::mutex` does not expose it, and glibc's implementation is not guaranteed to use it, so a real-time control path generally avoids locks shared with lower-priority threads. Options:

- Lock-free or wait-free handoff (below).
- A `pthread_mutex_t` configured with `PTHREAD_PRIO_INHERIT`, wrapped in a RAII class, with tiny, allocation-free critical sections.
- Single-writer ownership: only one thread ever mutates a given object.

#### Lock Hygiene

- Hold locks for the shortest time. Never call unknown code (callbacks, virtual functions, user hooks), perform I/O, or allocate while holding a lock that a real-time thread may need.
- Document which mutex guards which data (`GUARDED_BY` annotations with Clang's thread safety analysis enforce this at compile time).
- Never lock in a signal handler or interrupt context.

**Example:** Clang thread-safety annotations (compile with `-Wthread-safety`).

```cpp
#include <mutex>

#define CAPABILITY(x)   __attribute__((capability(x)))
#define GUARDED_BY(x)   __attribute__((guarded_by(x)))
#define REQUIRES(x)     __attribute__((requires_capability(x)))

class Config {
 public:
  void set_gain(double g) {
    std::scoped_lock lk(m_);
    gain_ = g;
  }
 private:
  std::mutex m_;
  double gain_ GUARDED_BY(m_) = 1.0;   // accessing gain_ without m_ held is a compile-time warning
};
```

For analysis to work with `std::mutex`, the standard library must itself carry capability annotations (libc++ does when built with the thread-safety option). Otherwise use a thin annotated wrapper mutex [behavior depends on the standard library in use].

#### One-Time Initialization

Function-local statics are initialized thread-safely (C++11 "magic statics"), with a guard that may take a lock on first use. For explicit control use `std::call_once` and `std::once_flag`. In real-time systems, force first use during initialization so the guard cost is not paid in the control loop.

---

### Atomics

#### std::atomic Basics

`std::atomic<T>` provides indivisible operations on `T` with a specified memory order. Properties:

- `T` must be trivially copyable. Integral, pointer, and floating-point specializations add arithmetic operations (floating-point `fetch_add` since C++20).
- `is_lock_free()` is a runtime query, and `is_always_lock_free` (C++17) is a compile-time constant. In real-time code, `static_assert(std::atomic<T>::is_always_lock_free)` guards against a hidden internal lock on targets lacking the needed instructions.
- Non-lock-free atomics typically use an internal lock table, which breaks real-time and async-signal-safety assumptions.
- `std::atomic_flag` is the only type guaranteed lock-free by the standard. `std::atomic<bool>` and small integers are lock-free on virtually all mainstream targets.

| Operation | Use |
| --- | --- |
| `load(order)` / `store(v, order)` | Reading and publishing |
| `exchange(v, order)` | Atomic swap, ownership handoff |
| `compare_exchange_strong/weak(expected, desired, success_order, failure_order)` | Conditional update, lock-free algorithms. `weak` may fail spuriously, so use it in loops |
| `fetch_add/sub/and/or/xor` | Counters, bit flags |
| `wait(old)`, `notify_one()`, `notify_all()` (C++20) | Block until value changes, without a separate mutex and condition variable |
| `std::atomic_ref<T>` (C++20) | Atomic access to a non-atomic object (for example an element in a shared array) |

#### Memory Orders

| Order | Guarantee | Typical use |
| --- | --- | --- |
| `memory_order_relaxed` | Atomicity and per-object modification order only. No ordering relative to other memory operations | Statistics counters, sequence numbers where ordering is irrelevant |
| `memory_order_acquire` (loads) | Later reads and writes in this thread cannot be reordered before this load. Pairs with a release | Consumer side of a publication |
| `memory_order_release` (stores) | Earlier reads and writes in this thread cannot be reordered after this store | Producer side of a publication |
| `memory_order_acq_rel` | Both, for read-modify-write operations | `exchange`, `fetch_add` used as a handoff |
| `memory_order_seq_cst` | Acquire/release plus a single global total order over all seq_cst operations | Default. Simplest reasoning |
| `memory_order_consume` | Dependency-ordered. Discouraged: compilers promote it to acquire, and its specification is under revision | Do not use |

**Guidance:** start with `seq_cst`. Weaken only where profiling shows a benefit and the argument for correctness is written down. On x86-64, acquire and release are free for plain loads and stores (the hardware is strongly ordered), so weak-order bugs often stay hidden until the code runs on Arm or POWER. Only `seq_cst` stores and read-modify-write operations carry extra cost on x86-64.

#### Publication Pattern (Release/Acquire)

**Example**

```cpp
#include <atomic>
#include <thread>
#include <cassert>

int payload = 0;                       // non-atomic data
std::atomic<bool> ready{false};

void producer() {
  payload = 42;                                     // (1)
  ready.store(true, std::memory_order_release);     // (2) release: publishes (1)
}

void consumer() {
  while (!ready.load(std::memory_order_acquire)) {} // (3) acquire: pairs with (2)
  assert(payload == 42);                            // (4) guaranteed: (1) happens-before (4)
}

int main() {
  std::thread t1(producer), t2(consumer);
  t1.join();
  t2.join();
}
```

The release store in (2) synchronizes with the acquire load in (3) that reads `true`. Therefore (1) happens-before (4), and the assert cannot fire. With `relaxed` on either side the assert may fail (on weakly ordered hardware, or after compiler reordering).

#### Reordering Litmus Tests

Litmus tests illustrate what the model permits. The store-buffering test:

```cpp
std::atomic<int> x{0}, y{0};
int r1, r2;

void t1() { x.store(1, std::memory_order_relaxed); r1 = y.load(std::memory_order_relaxed); }
void t2() { y.store(1, std::memory_order_relaxed); r2 = x.load(std::memory_order_relaxed); }
// Outcome r1 == 0 && r2 == 0 is permitted with relaxed, and also with release/acquire.
// It is forbidden only when all four operations are memory_order_seq_cst.
```

This is why Dekker-style and Peterson-style mutual exclusion algorithms need `seq_cst` (or explicit full fences): release/acquire does not order a store before a later load to a different location.

| Pattern | Required order |
| --- | --- |
| Message passing (flag then data) | Release store, acquire load |
| Store buffering (each thread writes then reads the other's variable) | `seq_cst`, or full fences |
| Independent reads of independent writes (IRIW) | `seq_cst` for all four operations to get a single agreed order |
| Counter incremented by many threads, read later after join | `relaxed` is sufficient (join provides the ordering) |

#### Fences

`std::atomic_thread_fence(order)` establishes ordering without an associated atomic object. A release fence before a relaxed store pairs with an acquire fence after a relaxed load. Fences are more powerful but easier to misuse than per-operation orders. `std::atomic_signal_fence` constrains only compiler reordering, which is relevant between a thread and a signal handler or ISR on the same core.

#### Compare-and-Swap Loops and the ABA Problem

**Example:** lock-free stack push, and why pop needs care.

```cpp
#include <atomic>

struct Node { int value; Node* next; };

class LockFreeStack {
 public:
  void push(Node* n) {
    n->next = head_.load(std::memory_order_relaxed);
    while (!head_.compare_exchange_weak(n->next, n,
                                        std::memory_order_release,
                                        std::memory_order_relaxed)) {
      // on failure, n->next was reloaded with the current head; retry
    }
  }
  // pop() is omitted deliberately: a naive pop is vulnerable to ABA (below)
  // and to use-after-free when another thread frees a node being read.
 private:
  std::atomic<Node*> head_{nullptr};
};
```

**ABA problem:** a thread reads head `A`, is preempted, other threads pop `A`, pop `B`, and push `A` back (same address, different contents). The first thread's CAS succeeds because the pointer value matches, but its assumption about `A->next` is stale. Mitigations: tagged pointers or version counters (double-width CAS or a packed counter), hazard pointers, epoch-based reclamation, or avoiding node reuse by design (fixed pools with index+generation handles). The C++26 standard library adds hazard pointers and RCU facilities (`<hazard_pointer>`, `<rcu>`) [Unverified: confirm compiler and library support before depending on them].

Prefer proven designs (SPSC ring buffer, triple buffer, seqlock) over inventing general lock-free containers. General multi-producer, multi-consumer lock-free structures are hard to verify and usually unnecessary in robotics.

---

### Real-Time Communication Patterns

#### Single-Producer Single-Consumer Ring Buffer

A wait-free SPSC queue is the standard tool for handing commands and telemetry across the real-time boundary. It needs only acquire/release ordering because each index has exactly one writer.

**Example**

```cpp
#include <array>
#include <atomic>
#include <cstddef>
#include <new>
#include <type_traits>

template <typename T, std::size_t N>
class SpscRing {
  static_assert(N >= 2 && (N & (N - 1)) == 0, "N must be a power of two");
  static_assert(std::is_nothrow_move_assignable_v<T> || std::is_trivially_copyable_v<T>,
                "T must be cheap and non-throwing to move");
  static_assert(std::atomic<std::size_t>::is_always_lock_free);

 public:
  bool try_push(const T& v) noexcept(std::is_nothrow_copy_assignable_v<T>) {
    const std::size_t h = head_.load(std::memory_order_relaxed);   // only this thread writes head_
    const std::size_t t = tail_.load(std::memory_order_acquire);   // observe consumer progress
    if (h - t == N) return false;                                  // full
    slots_[h & mask_] = v;
    head_.store(h + 1, std::memory_order_release);                 // publish the slot
    return true;
  }

  bool try_pop(T& out) noexcept(std::is_nothrow_copy_assignable_v<T>) {
    const std::size_t t = tail_.load(std::memory_order_relaxed);   // only this thread writes tail_
    const std::size_t h = head_.load(std::memory_order_acquire);   // observe producer progress
    if (h == t) return false;                                      // empty
    out = slots_[t & mask_];
    tail_.store(t + 1, std::memory_order_release);                 // free the slot
    return true;
  }

 private:
  static constexpr std::size_t mask_ = N - 1;
  alignas(64) std::atomic<std::size_t> head_{0};
  alignas(64) std::atomic<std::size_t> tail_{0};
  alignas(64) std::array<T, N> slots_{};
};
```

Ordering analysis: the producer's release store of `head_` makes the slot write visible to the consumer's acquire load. The consumer's release store of `tail_` ensures its read of the slot completes before the producer may overwrite it (the producer's acquire load of `tail_` pairs with it). Using `alignas(64)` places indices on separate cache lines to avoid false sharing. [`std::hardware_destructive_interference_size` can replace the constant where the library provides it, though compilers may warn about ABI stability.]

Note that only one thread may push and one thread may pop. Using it with two producers is a data race.

#### Triple Buffer ("Latest Value" Mailbox)

When the consumer wants only the newest sample (a sensor reading or a setpoint) and the producer must never block, a triple buffer provides a wait-free handoff. Three slots rotate between the writer, a shared "middle" slot, and the reader.

**Example**

```cpp
#include <array>
#include <atomic>
#include <cstdint>
#include <type_traits>

template <typename T>
class TripleBuffer {
  static_assert(std::is_trivially_copyable_v<T>);
  static_assert(std::atomic<std::uint8_t>::is_always_lock_free);

  static constexpr std::uint8_t kIdxMask = 0x03;
  static constexpr std::uint8_t kFresh = 0x04;      // middle slot holds unread data

 public:
  // Writer thread only: write into the back buffer, then publish.
  T& write_slot() noexcept { return slots_[back_]; }

  void publish() noexcept {
    // Swap the writer's slot with the middle slot and mark the middle as fresh.
    const std::uint8_t old =
        middle_.exchange(static_cast<std::uint8_t>(back_ | kFresh), std::memory_order_acq_rel);
    back_ = old & kIdxMask;
  }

  // Reader thread only: returns true if new data arrived since the last call.
  bool acquire(T& out) noexcept {
    if (!(middle_.load(std::memory_order_relaxed) & kFresh)) {
      out = slots_[front_];                          // no new data: return the previous latest
      return false;
    }
    const std::uint8_t old =
        middle_.exchange(front_, std::memory_order_acq_rel);   // clears the fresh flag
    front_ = old & kIdxMask;
    out = slots_[front_];
    return true;
  }

 private:
  std::array<T, 3> slots_{};
  std::atomic<std::uint8_t> middle_{1};   // slot 1 starts as middle, not fresh
  std::uint8_t back_ = 0;                 // owned by writer
  std::uint8_t front_ = 2;                // owned by reader
};
```

Ownership invariants: each slot is owned by exactly one of (writer, reader, middle) at any time, and the `exchange` operations transfer ownership atomically with acquire/release semantics. The writer and reader never touch the same slot concurrently. Test this class with ThreadSanitizer and a stress test before use.

#### Seqlock for Small Shared State

A seqlock lets one writer update a small structure while many readers copy it without blocking the writer. Readers retry if a write overlapped their read. It is attractive for a controller publishing its latest state (a few dozen bytes) to monitors.

**Example**

```cpp
#include <atomic>
#include <cstdint>
#include <cstring>
#include <type_traits>

template <typename T>
class SeqLock {
  static_assert(std::is_trivially_copyable_v<T>);

 public:
  void store(const T& v) noexcept {                   // single writer
    const std::uint32_t s = seq_.load(std::memory_order_relaxed);
    seq_.store(s + 1, std::memory_order_relaxed);     // odd: write in progress
    std::atomic_thread_fence(std::memory_order_release);
    std::memcpy(&data_, &v, sizeof(T));
    seq_.store(s + 2, std::memory_order_release);     // even: stable
  }

  T load() const noexcept {                           // any number of readers
    T copy;
    std::uint32_t s0, s1;
    do {
      s0 = seq_.load(std::memory_order_acquire);
      std::memcpy(&copy, &data_, sizeof(T));
      std::atomic_thread_fence(std::memory_order_acquire);
      s1 = seq_.load(std::memory_order_relaxed);
    } while ((s0 & 1u) || s0 != s1);
    return copy;
  }

 private:
  alignas(64) std::atomic<std::uint32_t> seq_{0};
  T data_{};
};
```

Caveat: formally, the reader's `memcpy` of non-atomic `data_` while the writer writes it is a data race under the C++ standard, even though the retry logic discards torn results. Production seqlocks either copy through relaxed atomic accesses (word-by-word `std::atomic_ref` or atomic words), or accept a technically-undefined construct that works on the compilers and architectures tested [Unverified: the standard has proposals for a safe formulation, so check current status]. The reader can also spin indefinitely if the writer is preempted mid-write, which matters when the reader is real-time and the writer is not. Prefer the triple buffer when the reader is real-time.

#### Pattern Selection

| Need | Pattern | Blocking behavior |
| --- | --- | --- |
| Ordered stream of messages (commands, events, log records) | SPSC ring buffer | Both sides wait-free; reports full or empty |
| Only the latest value matters (sensor sample, setpoint) | Triple buffer | Both sides wait-free |
| Small state broadcast to many readers | Seqlock (writer real-time) | Writer wait-free; readers may retry |
| Many producers or consumers | Per-producer SPSC rings aggregated by a single consumer, or a mutex-protected queue on non-real-time threads | Avoids general MPMC lock-free complexity |
| Rarely changing configuration | Build a new immutable object, then swap a pointer atomically; reclaim the old object on a non-real-time thread | Reader wait-free |

---

### Futures, Promises, and Asynchronous Tasks

`std::promise`/`std::future` communicate one result (or exception) from one thread to another. `std::async` launches a task, and `std::packaged_task` wraps a callable for manual scheduling.

**Example:** run a planner without blocking the caller.

```cpp
#include <chrono>
#include <future>
#include <iostream>
#include <vector>

std::vector<double> plan_path(double goal) {
  // ... long computation ...
  return {0.0, goal / 2.0, goal};
}

int main() {
  using namespace std::chrono_literals;

  // std::launch::async forces a new thread; the default policy may defer execution.
  std::future<std::vector<double>> f = std::async(std::launch::async, plan_path, 5.0);

  while (f.wait_for(10ms) != std::future_status::ready) {
    // keep servicing other work
  }
  for (double p : f.get()) std::cout << p << ' ';
  std::cout << '\n';
}
```

**Output**

```text
0 2.5 5
```

Pitfalls:

- With the default launch policy the implementation may defer the task until `get()` or `wait()`, so always specify `std::launch::async` if concurrency is required.
- The destructor of a future obtained from `std::async` blocks until the task completes. An unnamed temporary future therefore serializes the program.
- `std::future` is single-shot and move-only. Use `std::shared_future` for multiple consumers.
- Futures allocate shared state and use synchronization internally, so they belong in non-real-time code.

---

### Cancellation with Stop Tokens

`std::stop_source` creates the request, `std::stop_token` observes it, and `std::stop_callback` runs a function when a stop is requested. Long-running planners and search routines should poll `stop_requested()` at bounded intervals so they can be preempted when the goal changes.

**Example**

```cpp
#include <atomic>
#include <chrono>
#include <iostream>
#include <stop_token>
#include <thread>

int main() {
  std::stop_source src;
  std::atomic<int> iterations{0};

  std::jthread solver([&](std::stop_token st) {
    std::stop_callback on_stop(st, [] { std::cout << "stop requested\n"; });
    while (!st.stop_requested()) {
      iterations.fetch_add(1, std::memory_order_relaxed);
      std::this_thread::sleep_for(std::chrono::milliseconds(1));
    }
  }, /* use the jthread's own token */);
}
```

The snippet above is intentionally incomplete in one respect: a `std::jthread` supplies its own stop token and does not accept a separate `stop_source`. For an externally owned source, pass its token to a plain callable instead:

```cpp
#include <atomic>
#include <chrono>
#include <iostream>
#include <stop_token>
#include <thread>

int main() {
  std::stop_source src;
  std::atomic<int> iterations{0};

  std::thread solver([&, st = src.get_token()] {
    std::stop_callback on_stop(st, [] { std::cout << "stop requested\n"; });
    while (!st.stop_requested()) {
      iterations.fetch_add(1, std::memory_order_relaxed);
      std::this_thread::sleep_for(std::chrono::milliseconds(1));
    }
  });

  std::this_thread::sleep_for(std::chrono::milliseconds(20));
  src.request_stop();           // wakes callbacks and sets the flag
  solver.join();
  std::cout << "iterations >= 1: " << (iterations.load() >= 1) << '\n';
}
```

**Output**

Illustrative. Exact iteration count varies, and the callback runs on the thread that calls `request_stop()` (here, the main thread):

```text
stop requested
iterations >= 1: 1
```

---

### Synchronization Primitives from C++20

| Primitive | Behavior | Example use |
| --- | --- | --- |
| `std::latch` | Single-use countdown. Threads wait until the counter reaches zero | Wait until all drivers have finished initialization |
| `std::barrier` | Reusable phase barrier with an optional completion function | Multi-threaded perception pipeline phases |
| `std::counting_semaphore` / `std::binary_semaphore` | Permit counting | Resource pools, rate limiting. A semaphore's release can be used from a non-real-time context to wake a worker |
| `std::atomic<T>::wait/notify_*` | Efficient blocking on a value change | Lightweight event flags |

**Example:** start-up rendezvous with `std::latch`.

```cpp
#include <latch>
#include <thread>
#include <vector>

void init_subsystem(int) { /* open device, allocate buffers, pre-fault memory */ }

int main() {
  constexpr int kDrivers = 4;
  std::latch ready(kDrivers);
  std::latch go(1);

  std::vector<std::jthread> threads;
  for (int i = 0; i < kDrivers; ++i) {
    threads.emplace_back([&, i] {
      init_subsystem(i);
      ready.count_down();        // announce readiness
      go.wait();                 // block until released
      // ... enter steady-state loop ...
    });
  }
  ready.wait();                  // all drivers initialized
  go.count_down();               // release them simultaneously
}
```

---

### Coroutines for Asynchronous Control Flow

C++20 coroutines are stackless functions that can suspend and resume. Their frames are normally heap-allocated (the compiler may elide the allocation in some cases), so they fit non-real-time orchestration (behavior sequencing, asynchronous I/O) and not the hard real-time loop. The standard provides only the language machinery (`co_await`, `co_yield`, `co_return`, `std::coroutine_handle`). Library types such as tasks and generators come from third-party libraries (cppcoro, libunifex, Asio awaitables), and `std::generator` was added in C++23.

Concurrency with coroutines still obeys the memory model: resuming a coroutine on a different thread requires the same happens-before edges (typically supplied by the executor's queue). Lifetimes of captured references across suspension points are a common source of use-after-free bugs.

---

### Parallel Algorithms and Senders/Receivers

#### Parallel Algorithms (C++17)

Many `<algorithm>` and `<numeric>` functions accept an execution policy:

```cpp
#include <algorithm>
#include <execution>
#include <numeric>
#include <vector>

double sum_squares(const std::vector<double>& v) {
  return std::transform_reduce(std::execution::par_unseq, v.begin(), v.end(), 0.0,
                               std::plus<>{}, [](double x) { return x * x; });
}
```

Notes:

- `par` allows multi-threaded execution, and `par_unseq` additionally permits vectorization, so callbacks must not take locks or otherwise rely on ordering.
- Floating-point reductions are reassociated, so results may differ bit-for-bit from a sequential run.
- Implementations (for example libstdc++ via a Threading Building Blocks backend) may need an extra library at link time. Thread pools created by these algorithms are not real-time-aware, so confine them to non-real-time perception and planning work.

#### Senders/Receivers (C++26 `std::execution`)

C++26 introduces a framework for composable asynchronous work (schedulers, senders, receivers) in `std::execution`. Reference implementations exist (stdexec from NVIDIA, libunifex) [Unverified: mainstream compiler and library availability varies, so verify the toolchain before adoption]. For robotics, the model offers structured concurrency, explicit scheduler selection (CPU pool, GPU, I/O context), and cancellation propagation through the same stop-token machinery.

---

### Data Races, Tools, and Verification

#### Common Sources of Data Races

| Source | Example | Fix |
| --- | --- | --- |
| Shared mutable state without synchronization | Two threads update a `std::vector` | Mutex, or restructure to single ownership |
| `volatile` used as a synchronization primitive | `volatile bool flag` | `std::atomic<bool>` (`volatile` gives no atomicity or ordering in C++) |
| Check-then-act | `if (!q.empty()) q.pop()` across threads | Make the check and action one atomic or locked operation |
| Publishing a partially constructed object | Pointer stored before constructor finishes | Construct fully, then release-store the pointer |
| Callbacks capturing `this` | Object destroyed while a worker thread holds a pointer | Ownership model with joined or cancelled threads before destruction, or `std::shared_ptr`/`weak_ptr` |
| False sharing | Independent counters on one cache line | `alignas(64)` per hot variable (a performance problem, not a correctness one) |
| Static initialization or destruction order | Thread uses a global during exit | Join all threads before `main` returns |
| Signal handler touching non-atomic state | Handler writes a plain `bool` | `volatile std::sig_atomic_t` or lock-free atomic only |

#### Tools

| Tool | Detects | Notes |
| --- | --- | --- |
| ThreadSanitizer (`-fsanitize=thread`) | Data races, some lock-order inversions | 5 to 15 times slowdown and several times memory increase [Inference: typical range, varies by program]. Cannot combine with AddressSanitizer |
| Helgrind / DRD (Valgrind) | Races, lock misuse | Much slower; useful where TSan is unavailable |
| Clang thread-safety analysis (`-Wthread-safety`) | Missing lock acquisition at compile time | Requires annotations |
| Relacy, CDSChecker, GenMC | Exhaustive exploration of weak-memory interleavings for lock-free algorithms | For verifying small, critical algorithms |
| `perf c2c` | Cache-line contention and false sharing | Linux with supporting hardware |
| `cyclictest`, tracing (`ftrace`, LTTng) | Scheduling latency, lock contention in a live system | Measure maximum, not average |
| Stress and soak tests on target hardware | Rare interleavings | Run on the real architecture (Arm vs x86), for long durations, under CPU load |

```bash
# Build and run a test suite under ThreadSanitizer
cmake -S . -B build-tsan -DCMAKE_BUILD_TYPE=RelWithDebInfo \
      -DCMAKE_CXX_FLAGS="-fsanitize=thread -fno-omit-frame-pointer -g"
cmake --build build-tsan -j
TSAN_OPTIONS="halt_on_error=1 second_deadlock_stack=1" ctest --test-dir build-tsan --output-on-failure
```

A clean TSan run is evidence, not proof: it detects only races that occur in the executions it observes, and it does not validate weak-ordering choices that happen to behave on the machine under test.

---

### Concurrency in Robotics Architectures

```mermaid
flowchart TB
    subgraph RT["Real-time domain: SCHED_FIFO, isolated cores, locked memory"]
        C["Control loop thread"]
    end
    subgraph NRT["Non-real-time domain"]
        P["Planner and perception workers"]
        L["Logger and telemetry thread"]
        N["Network and ROS 2 executor threads"]
    end
    P -- "SPSC ring: trajectories" --> C
    N -- "triple buffer: latest setpoint" --> C
    C -- "SPSC ring: telemetry records" --> L
    C -- "seqlock or triple buffer: state snapshot" --> N
    W["Watchdog thread or hardware watchdog"] -. "reads heartbeat counter (atomic, relaxed)" .-> C
```

Design rules:

1. **One owner per mutable object.** Data moves between threads by message passing or by transferring ownership, not by sharing mutable state.
2. **The real-time thread never blocks on a lock held by non-real-time code**, never allocates, and never waits for a non-real-time thread.
3. **Bound everything.** Queues have fixed capacity and defined overflow behavior (drop oldest, drop newest, or fault). Silent unbounded growth turns into latency or memory exhaustion.
4. **Stale data handling is explicit.** Messages carry sequence numbers or timestamps, and the controller defines behavior when commands stop arriving (hold, ramp down, safe stop).
5. **Shutdown is orchestrated.** Request stop via stop tokens, drain queues, join threads in dependency order, and destroy shared objects only after all users have exited.
6. **Heartbeat monitoring.** The control thread increments an atomic counter each cycle (`relaxed` is sufficient for a pure liveness counter). An independent watchdog detects a stalled counter and commands the safe state.

**Example:** heartbeat watchdog.

```cpp
#include <atomic>
#include <chrono>
#include <cstdint>
#include <stop_token>
#include <thread>

std::atomic<std::uint64_t> g_heartbeat{0};

void control_cycle_tail() noexcept {
  g_heartbeat.fetch_add(1, std::memory_order_relaxed);   // called once per control period
}

void watchdog(std::stop_token st, void (*enter_safe_state)()) {
  using namespace std::chrono_literals;
  std::uint64_t last = g_heartbeat.load(std::memory_order_relaxed);
  int stalled_periods = 0;
  while (!st.stop_requested()) {
    std::this_thread::sleep_for(5ms);                    // several control periods
    const std::uint64_t now = g_heartbeat.load(std::memory_order_relaxed);
    stalled_periods = (now == last) ? stalled_periods + 1 : 0;
    last = now;
    if (stalled_periods >= 3) {                          // about 15 ms without progress
      enter_safe_state();                                // must itself be real-time safe
      return;
    }
  }
}
```

A software watchdog shares the machine with the thing it monitors, so a hardware watchdog or an independent safety controller remains necessary for safety-relevant functions.

---

### Performance Considerations

- **Contention:** a contended mutex can cost microseconds because of kernel futex calls and context switches, while an uncontended one costs tens of nanoseconds [Inference: order of magnitude, varies by platform]. Reduce contention by shortening critical sections, sharding state, or replacing sharing with message passing.
- **Cache-line bouncing:** every atomic read-modify-write on a shared line moves ownership between cores. Counters incremented by many threads scale poorly, so keep per-thread counters and aggregate periodically.
- **False sharing:** pad or align independently written data to cache-line boundaries.
- **Spinlocks:** spinning is only reasonable for very short critical sections on dedicated cores. A spinning thread preempted while holding the lock wastes the entire time slice of waiters, and user-space spinlocks are dangerous with priority-based real-time scheduling, because a high-priority spinner can starve the lock holder indefinitely on a single core.
- **Memory order cost:** on x86-64, `seq_cst` loads cost the same as acquire loads, while `seq_cst` stores use a full barrier (an `xchg` or `mfence`). On Arm, the architecture provides dedicated acquire/release instructions, and weaker orders can reduce cost more visibly. Benchmark on the target.
- **Thread count:** more threads than cores adds context switches. Pin real-time threads to isolated cores, and size worker pools to the remaining cores.
- **NUMA and affinity:** keep a thread and the data it touches on the same node.

---

### Common Pitfalls

| Pitfall | Consequence | Better practice |
| --- | --- | --- |
| Treating `volatile` as atomic | Data races, torn reads | `std::atomic` with explicit orders |
| Using `memory_order_relaxed` for publication | Consumer sees stale or partial data, especially on Arm | Release/acquire pair for handoffs |
| Weakening orders by guesswork or by testing only on x86 | Latent bugs that appear on another architecture or compiler version | Start from `seq_cst`, document each weakening, test on the target architecture, use a model checker for critical algorithms |
| `std::mutex` shared with a real-time thread | Priority inversion, unbounded latency | Lock-free handoff, or a priority-inheritance mutex with tiny critical sections |
| Condition variable wait without a predicate | Lost wakeups and spurious wakeups cause hangs or wrong behavior | Always `wait(lock, predicate)` |
| Notifying while the predicate state is modified outside the mutex | Missed wakeups | Modify the shared state under the same mutex used for waiting |
| Detached threads (`std::thread::detach`) | Use-after-free during shutdown | `std::jthread`, explicit join, and stop tokens |
| Dropping the future returned by `std::async` | Silent serialization | Hold the future and handle completion |
| Lock-based code calling out to callbacks while holding a lock | Deadlock and reentrancy bugs | Copy data out, release the lock, then call out |
| Re-implementing general lock-free containers | ABA, reclamation bugs, subtle memory-order errors | Use SPSC rings, triple buffers, or vetted libraries |
| Atomics of non-lock-free sizes in the real-time path | Hidden internal locks | `static_assert(std::atomic<T>::is_always_lock_free)` |
| Unsynchronized access to shared `std::shared_ptr` object (not its control block) | Data race | Use `std::atomic<std::shared_ptr<T>>` (C++20) or protect with a lock |
| Assuming `shared_ptr` makes the pointee thread-safe | Races on the managed object | The control block is thread-safe, the pointee is not |
| Signal-handler or ISR code using locks or `printf` | Deadlock | Lock-free atomics and `volatile std::sig_atomic_t` only |

---

**Conclusion**

The C++ memory model turns concurrency from a platform-dependent folklore into a precise contract: programs free of data races behave as if threads' operations were interleaved in a sequentially consistent order (when only `seq_cst` is used), and weaker orders trade that simplicity for performance under explicit happens-before rules. In robotics, the practical approach is to confine locks and condition variables to non-real-time components, move data across the real-time boundary with wait-free structures (SPSC rings, triple buffers) whose ordering arguments are written down, give every thread a clear owner and a cancellation path, and validate with ThreadSanitizer, model checking for critical lock-free code, and latency measurement on the target hardware.

**Related Topics**

- Real-time Linux (PREEMPT_RT), `SCHED_FIFO`, and priority inheritance
- Memory locking, page faults, and cache effects
- Lock-free and wait-free algorithm design, and safe memory reclamation (hazard pointers, epoch-based reclamation, RCU)
- Formal models of weak memory (x86-TSO, ARMv8, C++ axiomatic models) and model checking tools
- ROS 2 executors, callback groups, and `realtime_tools`
- Structured concurrency with senders/receivers and coroutine libraries
- Parallel perception pipelines and GPU/CPU task graphs
- Thread pools, work stealing, and task schedulers in robotics middleware
- Rust ownership and `Send`/`Sync` as an alternative concurrency safety model
- Watchdog design and safe-state architectures for functional safety
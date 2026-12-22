## Lock Free and Wait Free Data Structures


### Overview

Lock-free and wait-free data structures are **non-blocking** concurrent data structures: no thread can prevent other threads from making progress by being suspended, preempted, or delayed while inside an operation. They are built from atomic hardware primitives (compare-and-swap, load-linked/store-conditional, fetch-and-add, exchange) instead of mutual-exclusion locks.

In robotics and automation software, they solve a specific problem: a hard or firm real-time thread (a 1 kHz joint-control loop, an EtherCAT cycle, a motor commutation ISR-adjacent task) must exchange data with non-real-time threads (planners, perception, logging, network I/O) without ever waiting on a lock that a lower-priority thread might hold.

**Key Points**

- **Blocking** algorithms (mutexes, semaphores, spinlocks) let a stalled lock holder stall everyone else.
- **Lock-free** guarantees that *some* thread always completes its operation in a finite number of steps (system-wide progress).
- **Wait-free** guarantees that *every* thread completes its operation in a bounded number of its own steps (per-thread progress, starvation-free).
- Wait-free is the strongest practical guarantee for worst-case execution time (WCET) analysis; lock-free is often sufficient when retries can be bounded by scheduling analysis.
- Correctness criterion: **linearizability**. Every operation appears to take effect atomically at a single instant (the linearization point) between its invocation and response.
- The hardest engineering problems are **memory ordering**, the **ABA problem**, and **safe memory reclamation**.

---

### Why Real-Time and Robotic Systems Need Them

#### Problems with Locks in Real-Time Code

| Problem | Description | Consequence in a control loop |
| --- | --- | --- |
| Priority inversion | A low-priority thread holds a lock needed by a high-priority thread; a medium-priority thread preempts the holder | Unbounded delay; missed deadline (the classic Mars Pathfinder 1997 failure mode) |
| Lock-holder preemption | The holder is descheduled while holding the lock | Waiters spin or sleep for a scheduler-quantum-sized delay |
| Deadlock | Circular lock acquisition | Total loss of the control loop |
| Convoying | Threads queue behind a slow holder | Jitter amplification |
| Non-async-signal-safe | Mutexes cannot be safely taken in signal handlers | Cannot share state with signal or interrupt-like contexts |
| Kernel involvement | Contended futex/mutex calls enter the kernel | Non-deterministic latency, page faults, scheduler activity |

Priority-inheritance mutexes (`PTHREAD_PRIO_INHERIT`) bound priority inversion but do not remove blocking; the blocking time still enters the schedulability analysis.

#### Schedulability Impact

For fixed-priority preemptive scheduling, the worst-case response time of task $i$ satisfies the recurrence:

$$R_i = C_i + B_i + \sum_{j \in hp(i)} \left\lceil \frac{R_i}{T_j} \right\rceil C_j$$

where $C_i$ is the WCET, $B_i$ is the maximum blocking time from lower-priority tasks holding shared resources, $T_j$ is the period of higher-priority task $j$, and $hp(i)$ is the set of higher-priority tasks. Wait-free communication drives $B_i$ toward $0$ for the shared object, at the cost of a slightly larger $C_i$ (extra atomic operations, possible copying).

For a lock-free operation implemented as a CAS retry loop, the operation's WCET is:

$$C_{op} \le (1 + r_{max}) \cdot c_{try}$$

where $c_{try}$ is the cost of one attempt and $r_{max}$ is the maximum number of failed attempts. If at most $m-1$ other cores each perform at most $k$ conflicting successful operations during the window in which the operation is in flight, then $r_{max} \le (m-1)k$. This bound holds only under those workload assumptions; a pure lock-free algorithm gives no per-thread bound on its own.

#### Typical Robotics Use Cases

| Scenario | Producer → Consumer | Suitable structure |
| --- | --- | --- |
| Non-RT ROS 2 subscriber delivers latest command to RT control loop | non-RT → RT | Triple buffer, or single-slot wait-free "latest value" buffer |
| IMU or encoder driver thread feeds control loop every sample | driver → RT | SPSC ring buffer |
| RT loop emits log records or telemetry to disk/network thread | RT → non-RT | SPSC ring buffer of fixed-size records |
| Several sensor threads feed a fusion thread | N producers → 1 consumer | MPSC queue |
| Job/task dispatch to worker pool | N → M | Bounded MPMC queue |
| Fast-read configuration (gains, limits) updated rarely | 1 writer → many RT readers | Seqlock, RCU-style pointer swap, left-right |
| Free-list of preallocated messages | many → many | Lock-free index stack |

---

### Progress Guarantees

#### Definitions

- **Blocking (deadlock-free / starvation-free with locks):** progress depends on the scheduler and on lock holders behaving.
- **Obstruction-free:** a thread that runs in isolation (all others suspended) completes in a bounded number of steps. Livelock is possible under contention.
- **Lock-free:** in any infinite execution, infinitely many operations complete. Individual threads may starve.
- **Wait-free:** every operation by every thread completes in a finite, bounded number of its own steps regardless of other threads.
- **Wait-free bounded (population-oblivious):** wait-free with a step bound independent of the number of threads, e.g., $O(1)$.

```mermaid
flowchart TD
    W["Wait-free: every thread bounded steps"] -->|implies| L["Lock-free: some thread always progresses"]
    L -->|implies| O["Obstruction-free: progress when running alone"]
    O -->|non-blocking family| N["Non-blocking algorithms"]
    B["Blocking: mutex, spinlock, semaphore"] -->|contrast| N
    B --> B1["Deadlock-free"]
    B --> B2["Starvation-free"]
```

#### Comparison

| Property | Mutex | Obstruction-free | Lock-free | Wait-free |
| --- | --- | --- | --- | --- |
| Survives thread suspension inside operation | No | Yes | Yes | Yes |
| System-wide progress | No | No (livelock) | Yes | Yes |
| Per-thread progress bound | No | No | No | Yes |
| Priority inversion possible | Yes | No | No | No |
| Starvation possible | Depends | Yes | Yes | No |
| Typical WCET analyzability | Needs $B_i$ | Poor | Needs retry bound | Direct |
| Typical implementation cost | Low | Medium | Medium–High | High |

**Key Points**

- A CAS retry loop is lock-free but generally **not** wait-free: an unlucky thread can lose every race.
- A single `fetch_add` or `exchange` is wait-free on hardware that implements it as one instruction (x86 `LOCK XADD`, `XCHG`, ARMv8.1 LSE `LDADD`/`SWP`). On architectures that build it from LL/SC loops, hardware may permit spurious failures, so strict wait-freedom depends on the platform.
- "Lock-free" describes progress, not speed. A lock-free structure under heavy contention can be slower than a well-behaved mutex because of cache-line bouncing.

---

### Hardware and Language Foundations

#### Atomic Primitives

| Primitive | Semantics | Notes |
| --- | --- | --- |
| Atomic load / store | Indivisible read/write of a naturally aligned word | Not sufficient for general lock-free structures |
| Test-and-set | Set flag, return old value | Consensus number 2 |
| Fetch-and-add / fetch-and-or etc. | Atomic RMW returning old value | Consensus number 2; wait-free on x86 |
| Exchange (swap) | Atomically replace value, return old | Consensus number 2 |
| Compare-and-swap (CAS) | If `*p == expected` then `*p = desired`; report success | Universal; x86 `CMPXCHG`, ARMv8.1 `CAS` |
| Load-linked / store-conditional (LL/SC) | Store succeeds only if location untouched since the load | ARM (pre-LSE), POWER, RISC-V `lr/sc`; immune to ABA in the hardware sense, but reservations can fail spuriously |
| Double-width CAS (DWCAS) | CAS on two adjacent words (16 bytes on 64-bit) | x86-64 `CMPXCHG16B` (needs `-mcx16`), ARM `CASP` / `LDXP`/`STXP` |

#### Consensus Hierarchy (Herlihy)

The **consensus number** of an object type is the maximum number of threads for which it can solve wait-free consensus (all threads agree on one proposed value).

| Object | Consensus number |
| --- | --- |
| Atomic read/write registers | $1$ |
| Test-and-set, swap, fetch-and-add, FIFO queue, stack | $2$ |
| $n$-register simultaneous assignment | $2n-2$ |
| Compare-and-swap, LL/SC | $\infty$ |

Consequence: with only loads and stores you cannot build a wait-free queue or stack for three or more threads. CAS or LL/SC is **universal**: any sequential object can be given a wait-free implementation using CAS plus an announce-and-help scheme (see Universal Construction below).

#### C++ Memory Model Essentials

C++11 and later (`std::atomic`) and Rust (`core::sync::atomic`) share the same order vocabulary.

| Order | Guarantee | Typical use |
| --- | --- | --- |
| `relaxed` | Atomicity only; no ordering with other locations | Counters, statistics, thread-private index reads |
| `acquire` (load) | Later reads/writes in this thread cannot move before it | Consumer reads a published flag/index |
| `release` (store) | Earlier reads/writes in this thread cannot move after it | Producer publishes data |
| `acq_rel` (RMW) | Both | CAS, exchange on shared control words |
| `seq_cst` | Single total order of all seq_cst operations, plus acq/rel | Default; needed for Dekker-style store-then-load patterns |

**Message-passing pattern** (the core of most SPSC structures):

```cpp
// Thread A (producer)
data = 42;                                   // plain write
ready.store(true, std::memory_order_release); // publish

// Thread B (consumer)
if (ready.load(std::memory_order_acquire)) {  // synchronizes-with A's release store
    assert(data == 42);                       // guaranteed visible
}
```

The release store synchronizes-with the acquire load that reads its value, establishing *happens-before* for all earlier writes.

**Architecture differences (behavior may vary by CPU and compiler):**

- x86-64 (TSO): only store→load reordering is visible in hardware; acquire loads and release stores compile to plain `mov`. Bugs from too-weak orders often **hide** on x86 and appear on ARM/POWER/RISC-V.
- ARMv8 / POWER / RISC-V: weakly ordered; acquire/release compile to `ldar`/`stlr` (or fences). Test lock-free code on the weak target platform used in production robots (commonly ARM64 such as Jetson or Raspberry Pi class boards).

#### `compare_exchange_weak` vs `compare_exchange_strong`

- `weak` may fail spuriously on LL/SC architectures even when the value matches; use it inside retry loops.
- `strong` never fails spuriously; use it when a single attempt is meaningful (not in a loop).
- On failure both write the current value into `expected`, so the loop can reuse it without an extra load.

#### Verifying Lock-Freedom of Types

```cpp
#include <atomic>

struct Pose { float x, y, theta; };            // 12 bytes
static_assert(std::atomic<std::uint64_t>::is_always_lock_free);
static_assert(!std::atomic<Pose>::is_always_lock_free || true); // check per platform

// Runtime query, when compile-time answer is "sometimes"
std::atomic<Pose> p;
bool lf = p.is_lock_free();
```

**Key Points**

- Atomics of size greater than the platform's native atomic width (typically 8 bytes; 16 with DWCAS) may be implemented with hidden locks via `libatomic`. That silently destroys real-time guarantees. Always assert `is_always_lock_free` on types used on the RT path.
- `std::atomic<std::shared_ptr<T>>` is commonly implemented with an internal lock pool in mainstream standard libraries [Unverified: varies by library version]. Do not use it on an RT path without verifying.

#### Cache Effects

- **False sharing:** two independently written variables on the same cache line cause coherence traffic. Pad and align producer-owned and consumer-owned indices to separate cache lines (`alignas(64)`; some ARM cores such as Apple silicon use 128-byte lines; C++17 provides `std::hardware_destructive_interference_size` where implemented).
- **Index caching:** each side keeps a private copy of the other side's index and refreshes it only when the queue appears full/empty, reducing cross-core traffic.
- **NUMA:** keep producer, consumer, and buffer on the same NUMA node for RT paths.

---

### Correctness: Linearizability and Its Pitfalls

An execution history is **linearizable** if each operation can be assigned a single linearization point within its [invocation, response] interval such that the resulting sequential order is valid for the object's sequential specification and respects real-time order of non-overlapping operations.

Linearization points for common operations:

| Structure | Operation | Linearization point |
| --- | --- | --- |
| SPSC ring | `push` | The release store that advances `head` |
| SPSC ring | `pop` | The release store that advances `tail` |
| Treiber stack | `push`/`pop` | The successful CAS on `top` |
| Michael–Scott queue | `enqueue` | The successful CAS that links the new node to `tail->next` |
| Michael–Scott queue | `dequeue` | The successful CAS that advances `head` |
| Triple buffer | `publish` | The `exchange` on the shared middle slot |

#### The ABA Problem

A thread reads value `A` from a location, is delayed, other threads change it to `B` and back to `A`, and the delayed thread's CAS succeeds even though the structure changed underneath.

Example (Treiber stack pop):

1. Thread 1 reads `top = A`, `A->next = B`, then is preempted.
2. Thread 2 pops `A`, pops `B`, frees `B`, pushes `A` back. Now `top = A`, `A->next = C` (or dangling).
3. Thread 1's `CAS(top, A, B)` succeeds and installs a stale/freed `B`.

Mitigations:

| Technique | Idea | Trade-offs |
| --- | --- | --- |
| Tagged pointers / version counters | Pair the pointer with a monotonically increasing counter; CAS both | Needs DWCAS or pointer packing; counter can theoretically wrap |
| Index + tag in one 64-bit word | Use array indices (32 bit) plus tag (32 bit) over a preallocated pool | Portable, no allocation; fixed capacity |
| Hazard pointers | Readers announce pointers they are about to dereference; reclaimers skip announced nodes | Per-access store + fence; bounded garbage |
| Epoch-based reclamation (EBR) | Retire nodes into the current epoch; free after all threads pass two epochs | Fast reads; a stalled thread blocks reclamation (unbounded garbage) |
| RCU (read-copy-update) | Readers run without synchronization; writers publish new versions and wait for a grace period | Excellent read side; write side may block or defer |
| Reference counting (`atomic` counts) | Count ownership | Contended counters; races between load and increment need care |
| LL/SC | Hardware detects any write | Not portable to CAS-only ISAs; spurious failures |

#### Safe Memory Reclamation Properties

| Scheme | Reader cost | Bounded garbage | Wait-free reads | Notes |
| --- | --- | --- | --- | --- |
| Hazard pointers | Store + full fence + revalidation | Yes | Lock-free protect loop | Standardization in C++26 (`std::hazard_pointer`) is adopted; library support varies by toolchain |
| EBR / QSBR | Near zero | No | Yes | Great when threads quiesce regularly (control loops naturally do) |
| RCU | Near zero | Depends on grace period | Yes | Linux kernel, userspace-RCU (`liburcu`); `std::rcu` adopted for C++26, support varies |
| Preallocated pool + tags | CAS only | N/A (no free) | N/A | Best fit for hard real-time: no `malloc`/`free` at all |

**Key Points**

- Any lock-free structure that frees nodes needs a reclamation scheme. `delete` inside a lock-free `pop` is a use-after-free bug unless protected.
- In hard real-time systems, the simplest robust strategy is to **never allocate or free in the RT path**: preallocate a fixed pool and recycle nodes through a lock-free free-list, protected against ABA with tags.

---

### Core Data Structures

#### 1. SPSC Ring Buffer (Wait-Free)

**Single-Producer Single-Consumer bounded queue.** Each index has exactly one writer, so no CAS is required; `push` and `pop` are wait-free with $O(1)$ steps.

Design rules:

- `head` (write position) is modified only by the producer; `tail` (read position) only by the consumer.
- Use free-running unsigned counters and mask with $N-1$ (capacity $N$ a power of two). Position is $head \bmod N$, and the queue is full when $head - tail = N$ (unsigned wraparound is well-defined because $N$ divides $2^{64}$).
- Producer publishes with `release` on `head`; consumer publishes free space with `release` on `tail`; each reads the other's index with `acquire`.

**Example**

```cpp
#include <atomic>
#include <array>
#include <cstddef>
#include <cstdint>
#include <type_traits>

#ifndef CACHELINE
#define CACHELINE 64
#endif

template <typename T, std::size_t N>
class SpscRing {
    static_assert(N >= 2 && (N & (N - 1)) == 0, "N must be a power of two");
    static_assert(std::is_nothrow_copy_assignable_v<T>, "RT path must not throw");
    static constexpr std::size_t kMask = N - 1;

public:
    // Producer thread only. Wait-free: no loops, no allocation.
    bool try_push(const T& v) noexcept {
        const std::size_t h = head_.load(std::memory_order_relaxed);
        if (h - tail_cache_ >= N) {                               // looks full
            tail_cache_ = tail_.load(std::memory_order_acquire);   // refresh
            if (h - tail_cache_ >= N) return false;                // truly full
        }
        buf_[h & kMask] = v;
        head_.store(h + 1, std::memory_order_release);             // linearization point
        return true;
    }

    // Consumer thread only. Wait-free.
    bool try_pop(T& out) noexcept {
        const std::size_t t = tail_.load(std::memory_order_relaxed);
        if (t == head_cache_) {                                    // looks empty
            head_cache_ = head_.load(std::memory_order_acquire);
            if (t == head_cache_) return false;                    // truly empty
        }
        out = buf_[t & kMask];
        tail_.store(t + 1, std::memory_order_release);             // linearization point
        return true;
    }

private:
    alignas(CACHELINE) std::atomic<std::size_t> head_{0};   // written by producer
    alignas(CACHELINE) std::size_t tail_cache_{0};          // producer-private
    alignas(CACHELINE) std::atomic<std::size_t> tail_{0};   // written by consumer
    alignas(CACHELINE) std::size_t head_cache_{0};          // consumer-private
    alignas(CACHELINE) std::array<T, N> buf_{};
};

// Fixed-size, trivially copyable log record for RT -> non-RT logging.
struct LogRecord {
    std::uint64_t t_ns;
    std::uint32_t id;
    float         values[6];
};
static_assert(std::is_trivially_copyable_v<LogRecord>);

SpscRing<LogRecord, 4096> g_log_ring;

// RT loop (producer)
inline void rt_log(const LogRecord& r) noexcept {
    (void)g_log_ring.try_push(r);   // drop on full: never block the control loop
}

// Non-RT writer thread (consumer)
void log_writer_loop() {
    LogRecord r;
    for (;;) {
        while (g_log_ring.try_pop(r)) { /* write r to file/socket */ }
        /* sleep or wait on eventfd; non-RT thread may block freely */
    }
}
```

**Key Points**

- Overflow policy is a design decision made explicitly: drop-newest (shown), drop-oldest (needs consumer-side cooperation or an MPSC variant), or count and report drops.
- Only one thread may call `try_push` and only one may call `try_pop`. Violating this silently corrupts the queue. Enforce with code review, debug thread-ID assertions, or type-level ownership (Rust splits the queue into `Producer`/`Consumer` handles).
- One slot can be sacrificed instead of using free-running counters (classic $head == tail$ empty, $(head+1) \bmod N == tail$ full); free-running counters use all $N$ slots.

#### 2. Triple Buffer (Wait-Free "Latest Value")

For "consumer wants the newest value and does not care about skipped older values" (setpoints, target poses, state estimates), a queue is wrong: it forces the consumer to drain stale items. A triple buffer gives a wait-free writer and a wait-free reader with a single shared atomic word.

Three buffers: one privately owned by the writer, one privately owned by the reader, one shared "middle" slot. A **dirty** bit marks whether the middle slot contains fresh data.

```mermaid
sequenceDiagram
    participant P as Producer
    participant M as Shared middle slot
    participant C as Consumer
    P->>P: write value into private buffer W
    P->>M: exchange W with dirty flag set, receive old middle index
    Note over P: W becomes the old middle index
    C->>M: load and test dirty flag
    C->>M: exchange R with dirty flag clear, receive published index
    Note over C: R becomes the published index
    C->>C: read value from private buffer R
```

**Example**

```cpp
#include <atomic>
#include <cstdint>
#include <type_traits>

template <typename T>
class TripleBuffer {
    static_assert(std::is_nothrow_copy_assignable_v<T>);
    static constexpr std::uint8_t kDirty = 0x4;
    static constexpr std::uint8_t kIdx   = 0x3;

public:
    TripleBuffer() = default;
    explicit TripleBuffer(const T& init) { buf_[0] = buf_[1] = buf_[2] = init; }

    // Producer thread only. Wait-free (one atomic exchange).
    void publish(const T& v) noexcept {
        buf_[write_] = v;
        const std::uint8_t old =
            middle_.exchange(static_cast<std::uint8_t>(write_ | kDirty),
                             std::memory_order_acq_rel);
        write_ = old & kIdx;                        // take the previous middle buffer
    }

    // Consumer thread only. Wait-free. Returns the newest published value.
    // `fresh` (optional) reports whether a new value arrived since last call.
    const T& read(bool* fresh = nullptr) noexcept {
        bool got = false;
        if (middle_.load(std::memory_order_relaxed) & kDirty) {
            const std::uint8_t old =
                middle_.exchange(static_cast<std::uint8_t>(read_),
                                 std::memory_order_acq_rel);
            read_ = old & kIdx;
            got = true;
        }
        if (fresh) *fresh = got;
        return buf_[read_];
    }

private:
    T buf_[3]{};
    std::uint8_t write_ = 0;                        // writer-private index
    std::uint8_t read_  = 1;                        // reader-private index
    std::atomic<std::uint8_t> middle_{2};           // shared index | dirty bit
};
```

**Key Points**

- The returned reference remains valid until the next `read()` call on the consumer thread, because the reader owns buffer `read_` privately.
- Writer and reader never touch the same buffer simultaneously; ownership transfers happen only through the `acq_rel` exchange.
- `exchange` is one instruction on x86 and ARMv8.1+. On older ARMv8.0 it compiles to an LL/SC loop, where strict wait-freedom depends on hardware forward-progress guarantees [Inference].
- Latest-value semantics only: intermediate values are intentionally lost.

#### 3. Seqlock (Wait-Free Writer, Optimistic Readers)

Single writer, many readers, small trivially copyable payload (calibration, gains, robot pose). The writer increments a sequence counter to an odd value, writes the data, then increments it to even. Readers snapshot the counter, copy the data, and retry if the counter changed or was odd.

- Writer: wait-free.
- Readers: **not** wait-free; they can retry if writes are continuous. They are lock-free with respect to writer progress, and retries are bounded by the writer's update rate (writer period $T_w$ and copy time $c_{copy}$ bound retries per read window to $\lceil c_{copy}/T_w \rceil + 1$ if the writer is periodic).

A naive seqlock that memcpy's a plain `T` has a formal data race in the C++ memory model. The version below copies through relaxed atomic words with fences, following the standard fix.

**Example**

```cpp
#include <atomic>
#include <cstdint>
#include <cstring>
#include <type_traits>

template <typename T>
class SeqLock {
    static_assert(std::is_trivially_copyable_v<T>);
    static_assert(sizeof(T) % sizeof(std::uint64_t) == 0, "pad T to a multiple of 8 bytes");
    static constexpr std::size_t kWords = sizeof(T) / sizeof(std::uint64_t);

public:
    // Single writer only.
    void write(const T& v) noexcept {
        std::uint64_t tmp[kWords];
        std::memcpy(tmp, &v, sizeof(T));
        const std::uint32_t s = seq_.load(std::memory_order_relaxed);
        seq_.store(s + 1, std::memory_order_relaxed);          // odd: write in progress
        std::atomic_thread_fence(std::memory_order_release);
        for (std::size_t i = 0; i < kWords; ++i)
            words_[i].store(tmp[i], std::memory_order_relaxed);
        seq_.store(s + 2, std::memory_order_release);          // even: stable
    }

    // Any number of readers. Retries only while a write overlaps.
    T read() const noexcept {
        std::uint64_t tmp[kWords];
        std::uint32_t s0, s1;
        do {
            s0 = seq_.load(std::memory_order_acquire);
            for (std::size_t i = 0; i < kWords; ++i)
                tmp[i] = words_[i].load(std::memory_order_relaxed);
            std::atomic_thread_fence(std::memory_order_acquire);
            s1 = seq_.load(std::memory_order_relaxed);
        } while ((s0 & 1u) || s0 != s1);
        T out;
        std::memcpy(&out, tmp, sizeof(T));
        return out;
    }

private:
    std::atomic<std::uint32_t> seq_{0};
    std::atomic<std::uint64_t> words_[kWords]{};
};
```

**Key Points**

- Never use a seqlock for data containing pointers the reader will dereference: a reader may observe a torn value before the retry check.
- Readers can be starved by a writer updating faster than the read takes; keep the payload small.
- Do not use when readers must never retry (use a triple buffer or left-right instead).

#### 4. Treiber Stack and Lock-Free Index Free-List (Lock-Free)

A **Treiber stack** is a singly linked list whose `top` pointer is updated with CAS. `push` links a new node to the current top and CASes `top`; `pop` reads top and next and CASes `top` to next. It is lock-free (a failed CAS means another thread's CAS succeeded), not wait-free.

For real-time use, the pointer-based version is problematic (ABA, reclamation, allocation). The RT-safe variant is an **index stack over a preallocated pool**, with a 32-bit tag packed next to a 32-bit index in one 64-bit atomic (no DWCAS required).

**Example**

```cpp
#include <atomic>
#include <cstdint>
#include <array>

// Lock-free stack of indices in [0, N). Tag increments on every successful CAS,
// so a recycled index cannot satisfy a stale CAS (ABA-safe until 2^32 wraps).
template <std::uint32_t N>
class IndexStack {
    static constexpr std::uint32_t kNil = 0xFFFFFFFFu;
    static constexpr std::uint64_t pack(std::uint32_t tag, std::uint32_t idx) {
        return (static_cast<std::uint64_t>(tag) << 32) | idx;
    }
    static constexpr std::uint32_t idx_of(std::uint64_t v) { return static_cast<std::uint32_t>(v); }
    static constexpr std::uint32_t tag_of(std::uint64_t v) { return static_cast<std::uint32_t>(v >> 32); }

public:
    explicit IndexStack(bool full) {
        if (full) {
            for (std::uint32_t i = 0; i < N; ++i) next_[i].store(i + 1 < N ? i + 1 : kNil, std::memory_order_relaxed);
            head_.store(pack(0, 0), std::memory_order_relaxed);
        } else {
            head_.store(pack(0, kNil), std::memory_order_relaxed);
        }
    }

    void push(std::uint32_t i) noexcept {
        std::uint64_t old = head_.load(std::memory_order_relaxed);
        std::uint64_t desired;
        do {
            next_[i].store(idx_of(old), std::memory_order_relaxed);
            desired = pack(tag_of(old) + 1, i);
        } while (!head_.compare_exchange_weak(old, desired,
                     std::memory_order_release, std::memory_order_relaxed));
    }

    bool pop(std::uint32_t& out) noexcept {
        std::uint64_t old = head_.load(std::memory_order_acquire);
        for (;;) {
            const std::uint32_t i = idx_of(old);
            if (i == kNil) return false;
            const std::uint32_t n = next_[i].load(std::memory_order_relaxed);
            const std::uint64_t desired = pack(tag_of(old) + 1, n);
            if (head_.compare_exchange_weak(old, desired,
                    std::memory_order_acquire, std::memory_order_acquire)) {
                out = i;
                return true;
            }
        }
    }

private:
    std::atomic<std::uint64_t> head_;
    std::array<std::atomic<std::uint32_t>, N> next_{};
};

// Preallocated object pool: alloc/free are lock-free and never touch the heap.
template <typename T, std::uint32_t N>
class LockFreePool {
public:
    LockFreePool() : free_(true) {}

    T* alloc() noexcept {
        std::uint32_t i;
        return free_.pop(i) ? &slots_[i] : nullptr;   // nullptr on exhaustion
    }
    void release(T* p) noexcept {
        free_.push(static_cast<std::uint32_t>(p - slots_.data()));
    }

private:
    IndexStack<N> free_;
    std::array<T, N> slots_{};
};
```

**Key Points**

- `next_` entries are `std::atomic` because a stalled `pop` may read `next_[i]` while another thread is concurrently re-pushing index `i`; a plain read would be a data race.
- The stale `next` read is harmless: the tag makes the CAS fail, and the loop retries with the refreshed `old`.
- The tag wraps after $2^{32}$ successful operations; for a pop to be fooled, the delayed thread must stay preempted across exactly a multiple of $2^{32}$ operations [Inference: considered negligible in practice, but document the assumption for safety-critical systems].
- `LockFreePool` is the standard building block for passing message pointers through SPSC/MPMC queues without allocation: allocate from the pool, fill the message, enqueue the pointer or index, and release it after consumption.

#### 5. Michael–Scott Queue (Lock-Free Unbounded MPMC)

The Michael–Scott (MS) queue is the canonical lock-free linked queue and the basis of `java.util.concurrent.ConcurrentLinkedQueue` and `boost::lockfree::queue`. It uses a **dummy node** so `head` and `tail` are never null and enqueue/dequeue touch different ends.

Pseudo-code:

```text
struct Node { T value; atomic<Node*> next; }
Queue { atomic<Node*> head, tail }   // initially both point to a dummy node

enqueue(v):
    n = new Node(v, next = null)
    loop:
        t = tail.load()
        next = t->next.load()
        if t != tail.load(): continue                 // tail moved; retry
        if next == null:
            if CAS(t->next, null, n):                 // linearization point
                CAS(tail, t, n)                       // swing tail (may fail; someone helped)
                return
        else:
            CAS(tail, t, next)                        // help: advance lagging tail

dequeue():
    loop:
        h = head.load(); t = tail.load(); next = h->next.load()
        if h != head.load(): continue
        if h == t:
            if next == null: return EMPTY
            CAS(tail, t, next)                        // help: tail is lagging
        else:
            v = next->value
            if CAS(head, h, next):                    // linearization point
                retire(h)                             // needs hazard pointers / EBR
                return v
```

**Key Points**

- The **helping** pattern (any thread that observes a lagging `tail` advances it) is what makes the algorithm lock-free: a stalled enqueuer never blocks others.
- Nodes must be protected (hazard pointers/EBR) or pooled with tags; `new`/`delete` inside makes it unsuitable for a hard-RT thread. Use it on soft-RT/non-RT paths, or with a preallocated pool.
- The enqueue and dequeue loops are unbounded in principle: lock-free, not wait-free.

#### 6. Bounded MPMC Queue (Sequence-Numbered Cells)

A bounded array queue where each cell carries a sequence number that encodes its state (ready-to-write for lap $k$, ready-to-read for lap $k$). Producers and consumers claim positions with CAS on `enq`/`deq`, then read/write the cell. It is widely used (Vyukov's bounded MPMC queue; variants in `atomic_queue`, `folly::MPMCQueue`, `moodycamel`-style designs).

**Example**

```cpp
#include <atomic>
#include <cstddef>
#include <cstdint>

template <typename T, std::size_t N>
class MpmcBounded {
    static_assert(N >= 2 && (N & (N - 1)) == 0);
    struct Cell { std::atomic<std::size_t> seq; T data; };

public:
    MpmcBounded() {
        for (std::size_t i = 0; i < N; ++i) cells_[i].seq.store(i, std::memory_order_relaxed);
    }

    bool try_push(const T& v) noexcept {
        std::size_t pos = enq_.load(std::memory_order_relaxed);
        for (;;) {
            Cell& c = cells_[pos & (N - 1)];
            const std::size_t seq = c.seq.load(std::memory_order_acquire);
            const std::intptr_t dif = static_cast<std::intptr_t>(seq) - static_cast<std::intptr_t>(pos);
            if (dif == 0) {                                   // cell free for this lap
                if (enq_.compare_exchange_weak(pos, pos + 1, std::memory_order_relaxed)) {
                    c.data = v;
                    c.seq.store(pos + 1, std::memory_order_release);   // publish
                    return true;
                }
            } else if (dif < 0) {
                return false;                                  // full
            } else {
                pos = enq_.load(std::memory_order_relaxed);    // lost the race; reload
            }
        }
    }

    bool try_pop(T& out) noexcept {
        std::size_t pos = deq_.load(std::memory_order_relaxed);
        for (;;) {
            Cell& c = cells_[pos & (N - 1)];
            const std::size_t seq = c.seq.load(std::memory_order_acquire);
            const std::intptr_t dif = static_cast<std::intptr_t>(seq) - static_cast<std::intptr_t>(pos + 1);
            if (dif == 0) {                                   // cell holds data for this lap
                if (deq_.compare_exchange_weak(pos, pos + 1, std::memory_order_relaxed)) {
                    out = c.data;
                    c.seq.store(pos + N, std::memory_order_release);   // free for next lap
                    return true;
                }
            } else if (dif < 0) {
                return false;                                  // empty
            } else {
                pos = deq_.load(std::memory_order_relaxed);
            }
        }
    }

private:
    alignas(64) Cell cells_[N];
    alignas(64) std::atomic<std::size_t> enq_{0};
    alignas(64) std::atomic<std::size_t> deq_{0};
};
```

**Key Points**

- Strictly speaking this design is **not lock-free**: a producer that has claimed a slot via CAS but is suspended before publishing the sequence number makes consumers see that slot as "not ready," so a preempted thread can delay others at that cell. It has high practical throughput and low latency, but for hard-RT analysis treat it as blocking-in-the-worst-case unless all participating threads are non-preemptible or pinned at the same or higher priority.
- The queue is FIFO per cell order but has no strict global linearization for observers that see `try_push == false` while other pushes are in flight; this is standard for bounded queues.

#### 7. Lock-Free Linked List and Hash Tables (Overview)

- **Harris list:** logical deletion by marking the low bit of the `next` pointer, then physical unlinking. Traversals help unlink marked nodes. Requires safe reclamation. **Michael's** refinement adds hazard-pointer compatibility.
- **Split-ordered lists (Shalev–Shavit):** a lock-free extensible hash table that keeps all items in one lock-free ordered list and adds bucket "shortcut" pointers lazily, allowing resizing without rehashing.
- **Skip lists (Fraser):** lock-free ordered maps used for priority queues.
- **Robotic use:** rarely on the hard-RT path; typically used in perception/planning threads (object tracking tables, task registries).

#### 8. Read-Mostly Sharing Patterns

| Pattern | Reader | Writer | Notes |
| --- | --- | --- | --- |
| Pointer swap + reclamation (RCU/EBR) | Wait-free | Publishes new immutable version; retires old | Ideal for parameters and maps |
| Left-Right | Wait-free | Blocking-free for writer relative to readers only via two instances and a read indicator; writers serialize | Readers never block; good for configuration tables |
| Double buffer with generation | Wait-free reads if reader is the only consumer and it finishes before the next flip | Single writer | Timing assumption required |
| Seqlock | Optimistic, retry | Wait-free | Small payloads |

---

### Wait-Free Construction Techniques

#### Bounded-Step Structures by Design

- **Single-writer per variable** (SPSC ring, triple buffer): no contention on any word, so every operation is a fixed number of instructions.
- **Fetch-and-add slot claiming:** producers claim positions with `fetch_add` (wait-free as one instruction) rather than CAS loops. Queues such as FAA-array queues and wait-free variants like wCQ use this to bound retries.
- **Per-thread slots:** each thread owns a cell (hazard pointer records, per-thread counters, statistics). Aggregation reads all cells (`O(threads)` bounded).

#### Universal Construction with Helping (Herlihy)

Any sequential object with an `apply(op)` function can be made wait-free for $n$ threads:

```text
announce[0..n-1]       // one slot per thread, holds pending operation
state: atomic pointer to immutable snapshot { object state, results[0..n-1], seq }

apply(tid, op):
    announce[tid] = op                              // publish intent
    repeat at most n+1 times:                       // bounded
        s = state.load()
        if op already applied in s (results[tid] set): return results[tid]
        new_s = copy(s)
        turn = s.seq mod n                          // round-robin priority
        for each thread j starting at turn:         // help pending ops in fair order
            if announce[j] pending and not applied: new_s.apply(announce[j])
        if CAS(state, s, new_s): return
```

Because each successful CAS applies the operations of up to all $n$ announced threads with priority rotating round-robin, a thread's operation is applied within $O(n)$ successful updates. Cost: copying the state on each attempt, so this is mostly of theoretical value unless the object is small.

#### Fast-Path/Slow-Path Methodology (Kogan–Petrank)

Practical wait-free data structures are often built as:

1. **Fast path:** run the ordinary lock-free algorithm for a bounded number of attempts, $K$.
2. **Slow path:** if all $K$ attempts fail, publish the operation in an announcement array with a phase number; all threads, before starting their own operation, help pending announced operations with older phase numbers.

Result: typical latency equals lock-free performance; worst-case per-operation steps become $O(K + n)$-bounded (with $n$ threads), giving a real wait-free bound.

#### Wait-Free Snapshots and Counters

- **Atomic snapshot** objects allow $n$ threads to update their own component and any thread to read a consistent view of all components, wait-free (Afek et al.), with $O(n)$ or $O(n^2)$ steps depending on the variant.
- **Statistics counters:** per-thread padded counters aggregated on read avoid contended `fetch_add`.

---

### Real-Time Robotics Architecture Pattern

The recommended pattern: the RT thread performs only wait-free operations against **preallocated** structures, never allocates, never blocks, never makes syscalls; non-RT threads do the blocking work.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 360" width="760" height="360" font-family="sans-serif" font-size="13">
<title>Lock-Free Communication in a Real-Time Control Architecture (svg_diagram)</title>
<text x="380" y="22" text-anchor="middle" font-size="15" font-weight="bold">Lock-Free Real-Time Control Architecture (svg_diagram)</text>
<rect x="290" y="120" width="180" height="120" rx="8" fill="#ffe9e0" stroke="#c0392b" stroke-width="2" />
<text x="380" y="148" text-anchor="middle" font-weight="bold">RT Control Thread</text>
<text x="380" y="168" text-anchor="middle">SCHED_FIFO, pinned core</text>
<text x="380" y="188" text-anchor="middle">1 kHz loop, no malloc</text>
<text x="380" y="208" text-anchor="middle">no mutex, no syscalls</text>
<rect x="30" y="60" width="170" height="60" rx="8" fill="#e8f1ff" stroke="#2c6fbb" stroke-width="2" />
<text x="115" y="86" text-anchor="middle" font-weight="bold">Planner / ROS 2 sub</text>
<text x="115" y="105" text-anchor="middle">non-RT</text>
<rect x="30" y="250" width="170" height="60" rx="8" fill="#e8f1ff" stroke="#2c6fbb" stroke-width="2" />
<text x="115" y="276" text-anchor="middle" font-weight="bold">Sensor Driver</text>
<text x="115" y="295" text-anchor="middle">IMU / encoders / camera</text>
<rect x="560" y="60" width="170" height="60" rx="8" fill="#e8f1ff" stroke="#2c6fbb" stroke-width="2" />
<text x="645" y="86" text-anchor="middle" font-weight="bold">Logger / Telemetry</text>
<text x="645" y="105" text-anchor="middle">disk, network (blocking OK)</text>
<rect x="560" y="250" width="170" height="60" rx="8" fill="#e8f1ff" stroke="#2c6fbb" stroke-width="2" />
<text x="645" y="276" text-anchor="middle" font-weight="bold">Config / Diagnostics</text>
<text x="645" y="295" text-anchor="middle">gains, limits, health</text>
<line x1="200" y1="100" x2="290" y2="145" stroke="#333" stroke-width="2" marker-end="url(#arr)" />
<text x="205" y="112" font-size="11">Triple buffer</text>
<text x="205" y="126" font-size="11">(latest command)</text>
<line x1="200" y1="270" x2="290" y2="220" stroke="#333" stroke-width="2" marker-end="url(#arr)" />
<text x="200" y="250" font-size="11">SPSC ring</text>
<line x1="470" y1="145" x2="560" y2="100" stroke="#333" stroke-width="2" marker-end="url(#arr)" />
<text x="480" y="112" font-size="11">SPSC ring</text>
<text x="480" y="126" font-size="11">(log records)</text>
<line x1="560" y1="270" x2="470" y2="220" stroke="#333" stroke-width="2" marker-end="url(#arr)" />
<text x="490" y="255" font-size="11">Seqlock / RCU</text>
<text x="380" y="345" text-anchor="middle" font-size="12">Arrows show data direction; all RT-side operations are wait-free or bounded-retry</text>
</svg>

**Example: Control Loop Skeleton**

```cpp
#include <time.h>
#include <sched.h>
#include <sys/mman.h>
#include <pthread.h>

struct Command { double q_target[6]; std::uint64_t stamp_ns; };
struct Sample  { double q[6]; double dq[6]; std::uint64_t stamp_ns; };
struct Gains   { double kp[6]; double kd[6]; };   // 96 bytes, multiple of 8

TripleBuffer<Command> g_cmd{Command{}};
SpscRing<Sample, 1024> g_samples;
SeqLock<Gains> g_gains;
SpscRing<LogRecord, 4096> g_log;

static void configure_rt_thread(int cpu, int prio) {
    mlockall(MCL_CURRENT | MCL_FUTURE);                    // no page faults later
    sched_param sp{}; sp.sched_priority = prio;
    pthread_setschedparam(pthread_self(), SCHED_FIFO, &sp);
    cpu_set_t set; CPU_ZERO(&set); CPU_SET(cpu, &set);
    pthread_setaffinity_np(pthread_self(), sizeof(set), &set);
}

void rt_control_loop() {
    configure_rt_thread(/*cpu=*/3, /*prio=*/80);
    timespec next; clock_gettime(CLOCK_MONOTONIC, &next);
    Sample latest{};
    for (;;) {
        // 1. Drain sensor samples (bounded: at most 8 per cycle)
        for (int i = 0; i < 8 && g_samples.try_pop(latest); ++i) {}

        // 2. Latest command and gains: both wait-free / bounded
        const Command& cmd = g_cmd.read();
        const Gains gains  = g_gains.read();

        // 3. Compute control law (bounded, allocation-free)
        // tau = kp*(q_target - q) - kd*dq ...

        // 4. Log without blocking
        rt_log(LogRecord{latest.stamp_ns, 1, {}});

        // 5. Absolute-time sleep to next period (1 ms)
        next.tv_nsec += 1'000'000;
        if (next.tv_nsec >= 1'000'000'000) { next.tv_nsec -= 1'000'000'000; ++next.tv_sec; }
        clock_nanosleep(CLOCK_MONOTONIC, TIMER_ABSTIME, &next, nullptr);
    }
}
```

**Key Points**

- Bound every loop on the RT path (drain at most $k$ items per cycle) so the WCET does not depend on producer behavior.
- Pair lock-free structures with the OS-level RT toolkit: `PREEMPT_RT` kernel or a co-kernel (Xenomai), `SCHED_FIFO`/`SCHED_DEADLINE`, CPU isolation (`isolcpus`, `nohz_full`), `mlockall`, pre-faulted stacks and heaps, disabled frequency scaling.
- Robotics frameworks expose related primitives: ROS 2 `realtime_tools` provides `RealtimeBuffer`, `RealtimePublisher`, and (in newer releases) lock-free queue wrappers; some of these use a non-blocking `try_lock` rather than a truly lock-free algorithm, so inspect the installed version's implementation before relying on it for hard-RT guarantees [Unverified: behavior differs across releases].
- Non-RT threads may block, allocate, and perform I/O freely; keep all of that on the other side of the queue.

---

### Libraries and Ecosystem

| Library | Language | Structures | Notes |
| --- | --- | --- | --- |
| `boost::lockfree` | C++ | `spsc_queue` (wait-free), `queue` (lock-free MPMC), `stack` | `fixed_sized<true>` avoids allocation; capacity template/ctor argument |
| `folly` | C++ | `ProducerConsumerQueue` (SPSC), `MPMCQueue` | `MPMCQueue` can block in worst case (turn-based) |
| `moodycamel::ConcurrentQueue` / `ReaderWriterQueue` | C++ | MPMC / SPSC | High throughput; MPMC dynamically allocates blocks |
| `atomic_queue` | C++ | Bounded MPMC/SPSC | Cell-sequence design, low latency |
| `libcds` | C++ | Many lock-free containers with hazard pointers/EBR | Comprehensive |
| `liburcu` | C | Userspace RCU, lock-free lists/queues | Linux-style RCU |
| Linux kernel | C | `kfifo`, `llist`, seqlock, RCU | Production reference implementations |
| `crossbeam` | Rust | Epoch-based reclamation, `ArrayQueue`, `SegQueue`, deque | Widely used |
| `rtrb` / `ringbuf` | Rust | Real-time SPSC ring buffers | Designed for audio/RT; split producer/consumer types |
| `loom` | Rust | Concurrency model checker | Explores interleavings and weak-memory behaviors |

Rust makes single-ownership constraints explicit: splitting a ring buffer into `Producer<T>` and `Consumer<T>` values (each `Send` but not `Sync`) statically prevents the second-producer bug that plagues C++ SPSC queues.

---

### Testing and Verification

Lock-free bugs are timing- and hardware-dependent; testing must combine multiple techniques.

| Technique | Detects | Tools |
| --- | --- | --- |
| Data-race detection | Unsynchronized shared accesses | ThreadSanitizer (`-fsanitize=thread`), Helgrind |
| Weak-memory model checking | Missing acquire/release, reordering bugs | Relacy, CDSChecker, GenMC, `loom` (Rust) |
| Systematic interleaving exploration | Logic bugs in CAS protocols | `loom`, CHESS-style tools, Nidhugg |
| Linearizability checking | Histories that no sequential order explains | Lincheck (JVM), Porcupine, Knossos-style checkers |
| Litmus tests | Hardware memory-model conformance | `herd7`, `diy`, `litmus7` |
| Formal specification | Protocol invariants and progress | TLA+, Spin, Iris/RustBelt-style proofs |
| Stress tests | Rare races on real hardware | Many-thread hammering on target ARM/x86, with checksums and sequence validation |
| Latency measurement | Jitter, worst-case spikes | `cyclictest`, histograms of per-iteration time, hardware timestamp counters |

Practical stress-test pattern:

```cpp
// Producer pushes 0,1,2,... ; consumer verifies strict order and no loss/duplication.
constexpr std::uint64_t kCount = 100'000'000;
SpscRing<std::uint64_t, 1024> q;

std::thread prod([&]{ for (std::uint64_t i = 0; i < kCount; ) if (q.try_push(i)) ++i; });
std::thread cons([&]{
    std::uint64_t expect = 0, v;
    while (expect < kCount) if (q.try_pop(v)) { assert(v == expect); ++expect; }
});
prod.join(); cons.join();
```

**Key Points**

- ThreadSanitizer finds data races but does not fully model every relaxed/acquire/release subtlety; use a weak-memory model checker for the core algorithm.
- Run stress tests on the actual deployment ISA (ARM64 in many robots). Passing on x86 alone is weak evidence.
- Add debug-only ownership assertions (producer thread id, consumer thread id) to catch SPSC contract violations.

---

### Common Pitfalls and Design Checklist

| Pitfall | Effect | Remedy |
| --- | --- | --- |
| Using `seq_cst` everywhere "to be safe" and never revisiting | Extra fences on ARM; harmless on correctness but costs cycles | Start correct, then relax with proof or model-checker evidence |
| Using `relaxed` without a happens-before edge | Consumer sees index update but stale data | Publish data with `release`, consume with `acquire` |
| Non-lock-free atomic types | Hidden mutex in `libatomic`; RT guarantee lost | `static_assert(is_always_lock_free)` |
| `new`/`delete`/`std::vector::push_back` inside RT path | Non-deterministic latency | Preallocate pools; fixed-capacity containers |
| ABA on pointer CAS | Corrupted structure, use-after-free | Tags, hazard pointers, EBR, or pooled indices |
| False sharing between head and tail | 2–10× slowdown, jitter | Cache-line alignment and padding |
| Unbounded CAS loops on RT path | Unbounded WCET | Bound retries; fall back to drop/skip; or use wait-free structure |
| Multiple producers on an SPSC queue | Silent data corruption | Type-level ownership; debug assertions |
| Torn reads of multi-word values | Inconsistent pose/state | Seqlock, triple buffer, or snapshot object |
| Blocking calls (`std::cout`, `printf`, `std::mutex`) mixed in | Priority inversion | Push work through a ring to a non-RT thread |
| Signal handler interaction | Deadlock if the handler takes a lock the interrupted code holds | Only lock-free atomics and `volatile sig_atomic_t` in handlers |
| Assuming lock-free is always faster | Slower under high contention | Benchmark with realistic core counts and payload sizes |

**Design decision procedure:**

1. Identify the communication pattern (SPSC, MPSC, MPMC, latest-value, read-mostly).
2. Choose the weakest structure that fits: single-writer wait-free designs before CAS-based ones.
3. Decide the overflow policy (drop, overwrite, back-pressure to non-RT side).
4. Preallocate everything; bound every loop.
5. Verify lock-freedom of every atomic type on the target ISA.
6. Model-check the core algorithm; stress-test on target hardware; measure latency jitter under load.

---

**Conclusion**

Lock-free and wait-free data structures let real-time robotic control loops exchange data with non-real-time software without lock-induced blocking, priority inversion, or unbounded latency. The practical toolbox is small: SPSC rings and triple buffers (wait-free), seqlocks and RCU/EBR patterns for read-mostly data, tagged index pools for allocation-free recycling, and CAS-based queues and stacks where multiple producers or consumers are unavoidable. Correctness hinges on the memory model, ABA-safe reclamation, and disciplined verification on the target hardware; timing guarantees additionally depend on the OS real-time configuration around the code.

**Related Topics**

- Memory models: C++ `std::atomic` orders, Java/Rust models, herd7 litmus tests, ARMv8/RISC-V/POWER ordering
- Safe memory reclamation in depth: hazard pointers, epoch-based reclamation, QSBR, RCU, `std::hazard_pointer`
- Wait-free algorithms research: fast-path/slow-path queues, wCQ, LCRQ, universal constructions, atomic snapshots
- Transactional memory (HTM/STM) and hardware lock elision as alternatives to hand-built lock-free code
- Priority inversion protocols: priority inheritance, priority ceiling, SRP; blocking-term analysis
- WCET analysis and schedulability for lock-free retry loops (Anderson et al.)
- Linux real-time tuning: PREEMPT_RT, `SCHED_DEADLINE`, `isolcpus`, `cyclictest`, Xenomai
- ROS 2 real-time design: `realtime_tools`, ros2_control update loop, executor and callback-group design
- Rust for real-time systems: `rtrb`, `crossbeam`, `loom`, `no_std` atomics
- Formal verification of concurrent data structures: TLA+, Iris, linearizability checking
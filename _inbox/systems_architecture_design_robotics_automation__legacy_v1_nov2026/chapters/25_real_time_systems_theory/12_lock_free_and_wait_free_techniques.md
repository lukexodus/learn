## Lock Free and Wait Free Techniques


### Overview

Concurrent real-time software must exchange data between tasks of different priorities, rates, and criticality, such as a 1 kHz servo loop, a 100 Hz estimator, and a best-effort logger. The conventional tool is the mutex. Under real-time scheduling, a mutex introduces three hazards:

- **Priority inversion:** a high-priority task waits for a lock held by a lower-priority task, which a medium-priority task can preempt for an unbounded time. Protocols such as priority inheritance and priority ceiling bound this, but they add analysis, blocking terms, and implementation requirements.
- **Deadlock and lock convoys:** lock-ordering errors, or many tasks queuing behind a descheduled holder, cause stalls that are hard to bound.
- **Fault propagation:** if a lock holder crashes, hangs, or is stopped by a debugger or an overrun monitor, every task that needs the lock stops with it.

**Non-blocking synchronization** removes locks from the critical path. Threads coordinate through atomic hardware operations (compare-and-swap, fetch-and-add, exchange, load-linked/store-conditional) and ordered memory accesses. Its *progress guarantees* are stated independently of the scheduler: the delay or failure of one thread cannot prevent others from making progress.

This reference covers:

- the progress hierarchy (blocking, obstruction-free, lock-free, wait-free) and the correctness criterion (linearizability);
- hardware primitives, consensus numbers, and memory ordering;
- the ABA problem and safe memory reclamation;
- wait-free construction techniques (single-writer designs, helping, fast-path/slow-path);
- practical structures (SPSC ring, triple buffer, seqlock, index-based free list, MPMC queues) with C++ code;
- timing analysis of non-blocking code, on a uniprocessor and on multicore;
- verification and testing, a robotics case study, a design decision procedure, and pitfalls.

**Key Points**

- "Lock-free" in everyday usage often means "no mutex." The formal guarantee is weaker than many assume: it ensures *system-wide* progress, not that *every* thread finishes in bounded time. Hard real-time bounds generally need **bounded wait-free** operations, or lock-free operations with an analyzable retry bound.
- The strongest practical technique is **avoiding sharing**: single-writer and single-reader designs (SPSC rings, triple buffers) are wait-free with a handful of instructions.
- Correctness depends on the memory model. Code that works on x86 can fail on ARM or RISC-V if memory orderings are too weak.
- Non-blocking does not mean interference-free. Contended atomics generate cache-coherence traffic that still counts against the WCET.

---

### Progress Guarantees

| Class | Guarantee | Typical failure mode | Real-time suitability |
| --- | --- | --- | --- |
| Blocking (mutex, spinlock, semaphore) | Progress depends on the lock holder being scheduled | Deadlock, priority inversion, convoying | Needs a resource protocol and blocking-time analysis |
| Obstruction-free | A thread that runs in isolation completes in a bounded number of its own steps | Livelock under contention (threads keep aborting each other) | Needs a contention manager; rarely used directly |
| Lock-free | In any execution, some thread completes an operation in a finite number of steps | Individual starvation (one thread retries forever while others succeed) | Needs an interference bound on retries |
| Wait-free | Every thread completes its operation in a finite number of its own steps | None regarding progress | Suitable; the step bound must also be *known* |
| Bounded wait-free | Wait-free, with an explicit step bound that does not depend on other threads' behavior | None | Best fit for hard real-time |
| Population-oblivious wait-free | The step bound is independent of the number of threads | None | Ideal; e.g., SPSC ring operations |

Each class implies the ones above it in the table, except that blocking is separate: wait-free implies lock-free, which implies obstruction-free.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 350" width="720" height="350" role="img" font-family="sans-serif">
<rect width="720" height="350" fill="#ffffff" />
<text x="360" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#222222">Progress Guarantee Hierarchy (svg_diagram)</text>
<rect x="20" y="50" width="150" height="250" rx="10" fill="#fed7d7" stroke="#c53030" stroke-width="2" />
<text x="95" y="80" text-anchor="middle" font-size="14" font-weight="bold" fill="#742a2a">Blocking</text>
<text x="95" y="104" text-anchor="middle" font-size="11" fill="#742a2a">mutex, spinlock,</text>
<text x="95" y="120" text-anchor="middle" font-size="11" fill="#742a2a">semaphore</text>
<text x="95" y="156" text-anchor="middle" font-size="11" fill="#742a2a">priority inversion</text>
<text x="95" y="172" text-anchor="middle" font-size="11" fill="#742a2a">deadlock, convoying</text>
<text x="95" y="208" text-anchor="middle" font-size="11" fill="#742a2a">holder delay stalls</text>
<text x="95" y="224" text-anchor="middle" font-size="11" fill="#742a2a">every waiter</text>
<rect x="200" y="50" width="500" height="250" rx="10" fill="#ebf8ff" stroke="#2b6cb0" stroke-width="2" />
<text x="450" y="72" text-anchor="middle" font-size="13" font-weight="bold" fill="#2a4365">Non-blocking: obstruction-free (isolation progress)</text>
<rect x="225" y="90" width="450" height="195" rx="10" fill="#bee3f8" stroke="#2b6cb0" stroke-width="1.5" />
<text x="450" y="112" text-anchor="middle" font-size="13" font-weight="bold" fill="#2a4365">Lock-free: some thread always completes</text>
<rect x="250" y="128" width="400" height="145" rx="10" fill="#9ae6b4" stroke="#2f855a" stroke-width="1.5" />
<text x="450" y="150" text-anchor="middle" font-size="13" font-weight="bold" fill="#22543d">Wait-free: every thread completes</text>
<rect x="275" y="165" width="350" height="95" rx="10" fill="#68d391" stroke="#276749" stroke-width="1.5" />
<text x="450" y="188" text-anchor="middle" font-size="12" font-weight="bold" fill="#1c4532">Bounded wait-free</text>
<text x="450" y="208" text-anchor="middle" font-size="11" fill="#1c4532">known step bound, independent of other threads</text>
<text x="450" y="228" text-anchor="middle" font-size="11" fill="#1c4532">SPSC ring, triple buffer, hardware fetch-and-add</text>
<text x="450" y="248" text-anchor="middle" font-size="11" fill="#1c4532">best fit for hard real-time paths</text>
<text x="360" y="330" text-anchor="middle" font-size="11" fill="#555555">Each inner class implies the outer non-blocking classes. Blocking is a separate family.</text>
</svg>

#### Refresher on non-blocking in the asynchronous model

Non-blocking progress conditions assume that any thread can be delayed arbitrarily (preempted, interrupted, stalled by a cache miss or page fault, or halted) at any instruction. A structure is non-blocking if these delays cannot stop other threads from completing their operations. That is why non-blocking designs tolerate preemption of a "holder": there is no holder.

#### What lock-free does not give you

Lock-freedom guarantees that *someone* completes, not that *you* do. Consider a CAS retry loop with $m$ threads: every failure of thread A's CAS corresponds to a success by another thread, so the system advances. Yet A could lose every round. For a real-time task, the worst-case number of retries must be bounded by analysis (see the section on timing analysis below), or the structure must be wait-free.

---

### Correctness: Linearizability

**Linearizability** (Herlihy and Wing, 1990) is the standard correctness condition for concurrent objects. Each operation appears to take effect atomically at a single instant, its **linearization point**, between its invocation and its response, and the resulting order is consistent with a legal sequential history and with the real-time order of non-overlapping operations.

| Structure | Typical linearization point |
| --- | --- |
| SPSC ring `push` | The release-store that publishes the new head index |
| SPSC ring `pop` | The release-store that publishes the new tail index |
| Treiber stack `push` or `pop` | The successful CAS on the head |
| Triple buffer `publish` | The atomic exchange on the middle slot index |
| Seqlock `write` | The final store of the even sequence number |

Identifying the linearization point of each operation is the first step of designing and proving a non-blocking algorithm. Linearizability is composable: a system built from linearizable objects is linearizable, which is one reason non-blocking objects are easy to integrate.

---

### Hardware Primitives and Consensus Numbers

#### Primitive operations

| Primitive | Semantics | x86-64 | Arm (typical) | RISC-V |
| --- | --- | --- | --- | --- |
| Atomic load/store | Indivisible aligned access | `mov` | `ldr`/`str` (with `ldar`/`stlr` for ordering) | `lw`/`sw` plus fences |
| Exchange (swap) | Write new value, return old | `xchg` | `swp` (LSE) or exclusive loop | `amoswap` |
| Fetch-and-add | Add and return old | `lock xadd` | `ldadd` (LSE) or exclusive loop | `amoadd` |
| Compare-and-swap (CAS) | Write if current equals expected | `lock cmpxchg` | `cas` (LSE) or exclusive loop | `lr`/`sc` loop |
| Load-linked/store-conditional (LL/SC) | Store succeeds only if no intervening write to the location | not provided | `ldxr`/`stxr` | `lr`/`sc` |
| Double-width CAS | CAS on two adjacent words | `cmpxchg16b` | `casp` (LSE) | not generally available |

Hardware details vary by processor generation, so check the architecture manual for the target.

**Wait-free versus lock-free on the same instruction.** A hardware single-instruction atomic such as `lock xadd` completes in bounded time, so `fetch_add` is wait-free there. On Arm cores without the Large System Extensions (LSE), `fetch_add` compiles to an exclusive load/store loop, which can retry if the exclusive monitor is cleared. It is then lock-free. Forward-progress guarantees for such loops are architecture-specific, so consult the architecture reference manual. Compiling for LSE (for example `-march=armv8.1-a`) selects single-instruction atomics where the core supports them.

#### The consensus hierarchy

Herlihy (1991) classified primitives by their **consensus number**: the largest number of threads for which the primitive can solve wait-free consensus (all threads agree on one proposed value).

| Primitive | Consensus number |
| --- | --- |
| Atomic read/write registers | 1 |
| Test-and-set, fetch-and-add, exchange, stack, queue | 2 |
| Compare-and-swap, LL/SC | $\infty$ |

Consequences:

- With only loads and stores, a wait-free implementation is possible for *two* threads in the single-producer/single-consumer pattern (Lamport's queue, 1977, under sequential consistency), but not for arbitrary objects shared by three or more threads.
- CAS and LL/SC are **universal**: they can build a wait-free implementation of any object for any number of threads (Herlihy's universal construction), although the generic construction is usually too slow for practice.

---

### Memory Ordering

Modern compilers and processors reorder memory accesses. Non-blocking code must state which orderings it needs. The C++11 (and C11, Rust) model offers these orders:

| Order | Guarantee | Typical use |
| --- | --- | --- |
| `relaxed` | Atomicity only, no ordering with other accesses | Private counters, statistics, cached copies |
| `acquire` (loads) | Later accesses cannot move before this load | Reading a "published" flag or index |
| `release` (stores) | Earlier accesses cannot move after this store | Publishing data by storing an index or flag |
| `acq_rel` (read-modify-write) | Both of the above | Exchange or CAS that both consumes and publishes |
| `seq_cst` | Single global order of all `seq_cst` operations | Default for simplicity, heavier on weakly ordered CPUs |

**The message-passing pattern** is the basis of most structures below:

```cpp
// Producer
data = 42;                                   // ordinary write
ready.store(true, std::memory_order_release); // publish

// Consumer
while (!ready.load(std::memory_order_acquire)) { }  // observe publish
use(data);                                   // guaranteed to see 42
```

The release store makes all earlier writes visible to any thread whose acquire load reads that stored value.

**Strong versus weak hardware.** x86 implements total store order (TSO), which only allows a later load to pass an earlier store to a different address. Arm, POWER, and RISC-V allow far more reordering. A missing `release` or `acquire` can be invisible on x86 and fail on Arm, so test on weakly ordered hardware if the code may run there.

**Data races are undefined behavior.** In C++ and Rust, a plain (non-atomic) access racing with a write is a data race, which makes the program undefined regardless of hardware. Payload shared without a protocol must be atomic, or protected by an ordering that excludes the race.

**False sharing and alignment.** Two variables on one cache line cause the line to bounce between cores even if threads never touch the same variable. Pad and align per-thread variables to the cache-line size (64 bytes on most x86 and many Arm parts, 128 bytes on some processors, so check the target). An atomic operation that straddles two cache lines (a split lock on x86) can lock the memory bus and degrade all cores, so keep atomics naturally aligned.

**Check what "lock-free" means in the library.** `std::atomic<T>::is_lock_free()` and `is_always_lock_free` report whether the implementation avoids internal locks. For large `T` (or double-width types without `cmpxchg16b` support), the library may use a hidden mutex or spinlock, silently reintroducing priority inversion. Assert at compile time:

```cpp
static_assert(std::atomic<std::uint64_t>::is_always_lock_free,
              "atomic<uint64_t> must be lock-free on this target");
```

---

### The ABA Problem

A CAS compares *values*, not *history*. If a location changes from A to B and back to A between a thread's read and its CAS, the CAS succeeds although the structure changed underneath.

```mermaid
sequenceDiagram
    participant T1 as Thread 1
    participant S as Stack head
    participant T2 as Thread 2
    T1->>S: read head = A and A.next = B
    Note over T1: preempted before CAS
    T2->>S: pop A
    T2->>S: pop B
    T2->>S: push A back with A.next = C
    T1->>S: CAS head from A to B succeeds
    Note over S: head now points to B, which was already removed
```

In the Treiber stack, this corrupts the list (node B is back in the stack although a thread owns it), and with dynamic allocation it can also be a use-after-free.

| Remedy | Idea | Notes |
| --- | --- | --- |
| Version tag (counter) | Pair the pointer or index with a counter incremented on every update, CAS the pair | Needs double-width CAS, or a packed index plus tag in one 64-bit word; tag wrap-around is theoretically possible but needs $2^{32}$ updates between a read and its CAS for a 32-bit tag |
| Index-based pools with tags | Nodes live in a preallocated array, links are indices | No dynamic allocation, ideal for RT |
| Hazard pointers | Threads publish pointers they are about to dereference, reclaimers skip protected nodes | Bounded unreclaimed memory; per-access cost |
| Epoch-based reclamation | Free memory only after all threads have passed an epoch | Fast, but one stalled thread blocks reclamation indefinitely |
| RCU | Readers run without synchronization in read-side sections, writers wait for a grace period | Excellent read side; grace-period waiting is blocking for writers |
| LL/SC | The store-conditional fails if the location was written at all, even with the same value | Removes ABA at the hardware level but is not available on x86 |

For hard real-time code, prefer **no reclamation problem at all**: preallocate fixed-size nodes at startup, never return memory to the general allocator, and use tagged indices.

---

### Wait-Free Design Techniques

#### 1. Avoid sharing: single-writer and single-reader structures

If each location has exactly one writer, no write-write conflict can occur, and many operations become a bounded sequence of loads and stores. SPSC ring buffers, triple buffers, and per-thread slots are wait-free by construction. When there are several producers, **give each its own SPSC channel** and let the consumer poll them. The consumer's cost is bounded by the number of producers.

#### 2. Hardware fetch-and-add

Counters, ticket dispensers, and slot allocators based on a single hardware `fetch_add` are wait-free where the instruction is a single atomic operation. Queue designs built around fetch-and-add (for example, Yang and Mellor-Crummey's wait-free queue) use it to claim slots without CAS retry loops.

#### 3. Helping (announce array)

Each thread **announces** its pending operation in a shared array. Threads that complete operations also help finish the announced operations of others, in a fixed order (for example by thread identifier or by a timestamp ticket). A thread's operation is guaranteed to be completed by someone within a bounded number of steps, typically $O(n)$ for $n$ threads. Herlihy's universal construction and the Kogan–Petrank wait-free queue use this idea. The cost is a higher constant factor and more complex memory management. [Inference: the exact step bound depends on the specific algorithm and the progress-assurance scheme used.]

#### 4. Fast-path/slow-path

Kogan and Petrank (2012) proposed a methodology that combines the speed of lock-free code with a wait-free worst case:

```text
operation(args):
    for attempt in 1..K:               # fast path: ordinary lock-free algorithm
        if try_once(args): return result
    announce(args)                     # slow path: helping mechanism
    help_pending_announcements()       # bounded by the number of threads
    return wait_for_my_result()
```

The fast path handles low contention with lock-free speed. The slow path starts only after $K$ failures and gives a worst case of roughly $K + O(n)$ steps (plus the cost of helping). This is attractive when average performance and worst-case bounds both matter.

#### 5. Bounded retry with preallocation

If the maximum number of concurrent operations on an object is known (for example, one task per core with bounded request rates), a CAS loop can have a provable retry bound. This is the basis of the analysis for lock-free objects under real-time scheduling, described below.

---

### Practical Structures

#### SPSC ring buffer (wait-free)

Use when exactly one producer thread and one consumer thread exchange a stream of messages that must not be lost. Both `push` and `pop` execute a constant number of instructions.

```cpp
#include <atomic>
#include <cstddef>
#include <type_traits>

template <typename T, std::size_t N>
class SpscRing {
    static_assert((N & (N - 1)) == 0, "N must be a power of two");
    static_assert(std::is_trivially_copyable_v<T>, "T must be trivially copyable");
    static constexpr std::size_t kMask = N - 1;

public:
    // Producer thread only. Returns false if the ring is full (never blocks).
    bool push(const T& v) noexcept {
        const std::size_t head = p_.head.load(std::memory_order_relaxed);
        if (head - p_.tail_cache == N) {                       // looks full: refresh
            p_.tail_cache = c_.tail.load(std::memory_order_acquire);
            if (head - p_.tail_cache == N) return false;
        }
        buf_[head & kMask] = v;                                // write payload
        p_.head.store(head + 1, std::memory_order_release);    // publish
        return true;
    }

    // Consumer thread only. Returns false if the ring is empty (never blocks).
    bool pop(T& out) noexcept {
        const std::size_t tail = c_.tail.load(std::memory_order_relaxed);
        if (tail == c_.head_cache) {                           // looks empty: refresh
            c_.head_cache = p_.head.load(std::memory_order_acquire);
            if (tail == c_.head_cache) return false;
        }
        out = buf_[tail & kMask];                              // read payload
        c_.tail.store(tail + 1, std::memory_order_release);    // free the slot
        return true;
    }

private:
    struct alignas(64) Producer {
        std::atomic<std::size_t> head{0};
        std::size_t tail_cache{0};          // producer-private copy of tail
    } p_;
    struct alignas(64) Consumer {
        std::atomic<std::size_t> tail{0};
        std::size_t head_cache{0};          // consumer-private copy of head
    } c_;
    alignas(64) T buf_[N];
};
```

Design notes:

- Indices grow without wrapping logic and are masked on access, which is correct for unsigned types and power-of-two capacity (the difference `head - tail` stays correct across wrap-around).
- The *cached* copy of the other side's index avoids reading the shared cache line on every operation, which reduces coherence traffic.
- The producer never overwrites a slot the consumer has not freed (checked through `tail`), and the consumer never reads a slot the producer has not published (checked through `head`).
- **Overflow policy must be explicit.** `push` returns `false` when full. The producer must not block. For a logger, drop and count. For commands, treat a full ring as a fault. A producer cannot safely "drop the oldest" element, since that is a consumer-side operation.
- The two-thread restriction is part of the contract. Two producers on the same ring break correctness.

#### Triple buffer (wait-free latest-value channel)

Use when the consumer needs the **most recent** value and intermediate values may be skipped: sensor state, pose estimates, setpoints. Three slots circulate among the writer, the reader, and a middle slot used for hand-off.

```cpp
#include <atomic>

template <typename T>
class TripleBuffer {
    static constexpr unsigned kDirty = 0x4;     // new data present in the middle slot
    static constexpr unsigned kIndexMask = 0x3;
    struct alignas(64) Slot { T value; };

public:
    // Writer thread only.
    T& write_slot() noexcept { return slots_[back_].value; }

    void publish() noexcept {                   // make the written slot visible
        const unsigned prev =
            middle_.exchange(back_ | kDirty, std::memory_order_acq_rel);
        back_ = prev & kIndexMask;              // writer takes the old middle slot
    }

    // Reader thread only.
    bool update() noexcept {                    // returns true if a newer value arrived
        if (middle_.load(std::memory_order_relaxed) & kDirty) {
            const unsigned prev =
                middle_.exchange(front_, std::memory_order_acq_rel);
            front_ = prev & kIndexMask;         // reader takes the fresh slot
            return true;
        }
        return false;
    }

    const T& read_slot() const noexcept { return slots_[front_].value; }

private:
    Slot slots_[3];
    unsigned back_  = 0;                        // writer-private slot index
    unsigned front_ = 2;                        // reader-private slot index
    std::atomic<unsigned> middle_{1};           // bits 0-1: slot index, bit 2: dirty
};
```

Properties:

- Each operation is one atomic exchange: bounded steps, and wait-free where `exchange` is a single instruction (on Arm without LSE it is an exclusive-access loop, which is lock-free).
- The writer is never blocked by the reader and vice versa, so a slow logger cannot delay the servo loop.
- Both sides always own a private slot, so `T` can be a large struct without tearing. Reads and writes of the payload need no atomics.
- Intermediate values are dropped by design. Use the SPSC ring when every value matters.

#### Seqlock (single writer, optimistic readers)

A seqlock protects a small block of data with a sequence counter. The writer makes the counter odd while writing and even when done. A reader samples the counter before and after copying and retries if it was odd or changed.

```cpp
#include <atomic>
#include <cstdint>
#include <cstddef>

template <std::size_t Words>
class SeqLock {
public:
    // Single writer thread. Wait-free.
    void write(const std::uint64_t (&src)[Words]) noexcept {
        const std::uint64_t s = seq_.load(std::memory_order_relaxed);
        seq_.store(s + 1, std::memory_order_relaxed);          // odd: write in progress
        std::atomic_thread_fence(std::memory_order_release);
        for (std::size_t i = 0; i < Words; ++i)
            data_[i].store(src[i], std::memory_order_relaxed);
        seq_.store(s + 2, std::memory_order_release);          // even: stable
    }

    // Any reader thread. One attempt; the caller decides what to do on failure.
    bool try_read(std::uint64_t (&dst)[Words]) const noexcept {
        const std::uint64_t s1 = seq_.load(std::memory_order_acquire);
        if (s1 & 1u) return false;                             // write in progress
        for (std::size_t i = 0; i < Words; ++i)
            dst[i] = data_[i].load(std::memory_order_relaxed);
        std::atomic_thread_fence(std::memory_order_acquire);
        return seq_.load(std::memory_order_relaxed) == s1;     // unchanged: consistent
    }

private:
    std::atomic<std::uint64_t> seq_{0};
    std::atomic<std::uint64_t> data_[Words] = {};
};
```

The payload words are relaxed atomics so that the concurrent reads and the write are not a data race under the language memory model. This follows the standard formulation for seqlocks in C++ (Boehm, 2012).

**Critical real-time caveat.** A seqlock reader is *not* wait-free: it retries while the writer is active. On a single core, a **high-priority reader that spins on an odd sequence number can never make progress if the writer is a lower-priority task that was preempted mid-write**. The reader keeps the CPU and the writer cannot finish. Two safe patterns:

1. Make `try_read` the only operation and, on failure, use the **previous sample** (staleness replaces waiting). The reader is then wait-free, at the cost of occasionally reading older data.
2. Ensure the writer's write section cannot be preempted by readers on the same core (for example, the writer has higher priority than every reader on that core, or the write section is non-preemptible and short).

On multicore, a reader on another core retries at most once per overlapping write, so the retry count is bounded by the writer's update rate.

#### Index-based free list (lock-free, allocation-free buffer pool)

A common real-time need is a pool of preallocated message buffers shared by several threads. The list below stores *indices*, not pointers, and packs a version tag with the head index in one 64-bit word, which defeats ABA with a single-width CAS and needs no heap.

```cpp
#include <atomic>
#include <cstdint>

template <std::uint32_t N>
class IndexFreeList {
    static_assert(std::atomic<std::uint64_t>::is_always_lock_free);
    static constexpr std::uint32_t kNil = 0xFFFFFFFFu;

    static constexpr std::uint64_t pack(std::uint32_t tag, std::uint32_t idx) {
        return (static_cast<std::uint64_t>(tag) << 32) | idx;
    }
    static constexpr std::uint32_t tag_of(std::uint64_t w) { return static_cast<std::uint32_t>(w >> 32); }
    static constexpr std::uint32_t idx_of(std::uint64_t w) { return static_cast<std::uint32_t>(w); }

public:
    IndexFreeList() {
        for (std::uint32_t i = 0; i + 1 < N; ++i) next_[i].store(i + 1, std::memory_order_relaxed);
        next_[N - 1].store(kNil, std::memory_order_relaxed);
        head_.store(pack(0, 0), std::memory_order_release);
    }

    // Returns an index in [0, N) or kNil if the pool is empty.
    std::uint32_t acquire() noexcept {
        std::uint64_t old = head_.load(std::memory_order_acquire);
        for (;;) {
            const std::uint32_t i = idx_of(old);
            if (i == kNil) return kNil;
            const std::uint32_t nxt = next_[i].load(std::memory_order_relaxed);
            if (head_.compare_exchange_weak(old, pack(tag_of(old) + 1, nxt),
                                            std::memory_order_acquire,
                                            std::memory_order_acquire))
                return i;
        }
    }

    void release(std::uint32_t i) noexcept {
        std::uint64_t old = head_.load(std::memory_order_relaxed);
        do {
            next_[i].store(idx_of(old), std::memory_order_relaxed);
        } while (!head_.compare_exchange_weak(old, pack(tag_of(old) + 1, i),
                                              std::memory_order_release,
                                              std::memory_order_relaxed));
    }

    static constexpr std::uint32_t nil() { return kNil; }

private:
    std::atomic<std::uint64_t> head_{0};
    std::atomic<std::uint32_t> next_[N];
};
```

Usage pattern: payload buffers live in a parallel array `Msg pool[N]`. A producer calls `acquire()`, fills `pool[i]`, and sends the *index* through an SPSC ring. The consumer reads the buffer and calls `release(i)`. The `next_` links are atomics because a concurrent `acquire` can read the link of a node that another thread is re-pushing. Each operation is lock-free (retry on CAS failure), and the retry count must be bounded by the analysis in the next section.

#### Multi-producer queues

| Structure | Progress | Allocation | Notes |
| --- | --- | --- | --- |
| Michael–Scott queue | Lock-free | Per-node, needs safe reclamation | Classic linked queue; reclamation (hazard pointers, epochs) is the hard part |
| Vyukov bounded MPMC queue | Practically fast, per-slot sequence numbers | None (fixed array) | A thread that stalls between claiming a slot and publishing it can delay consumers of that slot, so it is not lock-free in the strict sense |
| LCRQ (Morrison and Afek) | Lock-free, fetch-and-add based | Ring segments | Needs double-width CAS |
| Wait-free queues (Kogan–Petrank, Yang–Mellor-Crummey) | Wait-free | Node-based or segment-based | Higher complexity and constant factors |
| Per-producer SPSC rings plus polling consumer | Wait-free | None | Simplest bounded design when producers are known in advance |

#### Library options

| Library | Relevant structures | Notes |
| --- | --- | --- |
| Boost.Lockfree | `spsc_queue` (wait-free), `queue`, `stack` (lock-free, tagged pointers) | Use `fixed_sized` options to avoid allocation; check `is_lock_free()` on the target |
| Folly | `ProducerConsumerQueue` (SPSC) | Fixed capacity |
| Rust standard library and crates | `std::sync::atomic`, `crossbeam`, `rtrb`, `heapless::spsc` | Check each crate for allocation and blocking behavior |
| Linux kernel | `kfifo` (SPSC), `llist`, seqlocks, RCU | Kernel code and kernel-space only |
| ROS 2 / ros2_control | `realtime_tools` buffers and publishers | Verify the current implementation to see which side may block [Unverified: details vary by version] |

---

### Timing Analysis of Non-Blocking Code

#### Wait-free operations

For a bounded wait-free operation, derive the WCET from a straight-line path:

$$C_{op} = C_{instr} + k \cdot \delta_{line}$$

where $C_{instr}$ is the worst-case time of the instruction path, $k$ is the number of distinct shared cache lines the operation touches, and $\delta_{line}$ is the worst-case time to obtain a line that another core holds modified (a coherence miss). The second term is a multicore interference bound: it depends on the platform and on the other cores' activity, so measure it under adversarial load or bound it through the interference analysis for the shared hardware.

#### Lock-free retry loops on a uniprocessor (fixed-priority preemptive)

On one core, a CAS in task $\tau_i$ can fail only if another task updated the object between $\tau_i$'s read and its CAS. That requires a *preemption*: while $\tau_i$ runs, no other task runs. Each job of a higher-priority task preempts $\tau_i$ at most once, so (Anderson, Ramamurthy, and Jeffay, 1997) the retries of one operation are bounded by the number of higher-priority job releases within the response time:

$$\rho_i \le \sum_{j \in \mathrm{hp}(i)} \left\lceil \frac{R_i}{T_j} \right\rceil$$

where $\rho_i$ is the retry bound for one operation of $\tau_i$, $T_j$ is the period (or minimum inter-arrival time) of task $j$, and $R_i$ is the response time. Only tasks that update the *same* object count, so the sum may be restricted to them. Let $s$ be the cost of one failed attempt (the work that must be redone). Include the retries in the response time recurrence for each task, with higher-priority tasks charged their own inflated execution times $C_j'$:

$$R_i = C_i + \rho_i\, s + \sum_{j \in \mathrm{hp}(i)} \left\lceil \frac{R_i}{T_j} \right\rceil C_j'$$

**Worked example** (times in µs, one lock-free update per job, all three tasks update the same object, $s = 5$):

| Task | $C$ | $T = D$ | Priority |
| --- | --- | --- | --- |
| $\tau_1$ | 100 | 1000 | highest |
| $\tau_2$ | 300 | 2000 | middle |
| $\tau_3$ | 500 | 5000 | lowest |

- $\tau_1$ has no higher-priority task, so $C_1' = 100$ and $R_1 = 100$.
- $\tau_2$: $R_2 = 300 + \rho_2 s + \lceil R_2/1000 \rceil \cdot 100$ with $\rho_2 = \lceil R_2/1000 \rceil$. Start at $w = 300$: $\rho_2 = 1$, so $w = 300 + 5 + 100 = 405$. Then $\lceil 405/1000 \rceil = 1$, so the value is stable: $R_2 = 405$. Its effective execution time, including the retry cost it may incur, is $C_2' = 300 + 5 = 305$.
- $\tau_3$: start at $w = 500$. $\rho_3 = \lceil w/1000 \rceil + \lceil w/2000 \rceil = 2$, so $w = 500 + 2 \cdot 5 + 1 \cdot 100 + 1 \cdot 305 = 915$. Check: $\lceil 915/1000 \rceil = 1$ and $\lceil 915/2000 \rceil = 1$, unchanged. So $R_3 = 915 \le 5000$.

The lock-free objects add 10 µs to $\tau_3$'s response time, and there is no blocking term, no priority inversion, and no protocol to configure. The analysis assumes a single core, preemptive fixed-priority scheduling, interference only from the listed tasks, and no other contending sources (interrupt handlers that update the object must be added as additional "tasks").

#### Lock-free retry loops on multicore

On several cores, a failed CAS can be caused by operations that run *in parallel* with $\tau_i$, so a preemption-count bound no longer applies. A bound requires a limit on how often the competing cores can complete updates during one attempt:

$$\rho_i \le \sum_{c \ne p} n_c(L)$$

where $p$ is the core running $\tau_i$ and $n_c(L)$ is the maximum number of updates core $c$ can complete in a window $L$ (derived from the arrival rates and response times of its tasks). This makes the bound depend on the behavior of other cores, which is a weakness compared with wait-free structures and is a reason to prefer **partitioned, single-writer designs** for hard real-time data paths.

**Other timing effects to include:**

- **Backoff** reduces coherence storms but adds delay and jitter, so cap it.
- **Spurious failure** of `compare_exchange_weak` (LL/SC platforms) adds retries even without contention. Use `compare_exchange_strong` where a bounded retry count matters, or include the spurious failures in $\rho_i$.
- **Interrupts** that touch the object count as higher-priority interferers in the preemption bound.

---

### Interaction with Real-Time Scheduling

- **No locks, no inversion.** A non-blocking structure removes the lock-related blocking term from response time analysis. Retry costs (lock-free) or step counts (wait-free) take its place.
- **Interrupt service routines** cannot block, so ISR-to-task communication is a natural fit for an SPSC ring (the ISR is the producer, the task is the consumer) or a single-writer latest-value slot. On a single-core microcontroller, compiler barriers plus atomic loads and stores are sufficient when ISR and task share a core. Cores without exclusive-access instructions (some Cortex-M0 class parts) implement read-modify-write atomics by briefly disabling interrupts, so check the toolchain and library behavior on the target.
- **Spinning on another thread's flag is not lock-free.** A loop `while(!flag) {}` waiting for another thread to act is a spinlock in disguise and reintroduces priority-inversion problems if that thread is preempted.
- **Helping and priorities.** In helping-based wait-free algorithms, a low-priority thread may complete a high-priority thread's operation. This is acceptable, but the helping work then runs at the helper's priority, which should be included in the analysis, and some designs make helping priority-aware.
- **Real-time memory.** `malloc`/`free` take internal locks and have variable execution time. Allocate everything at startup, lock memory (`mlockall`), and recycle buffers through a pool.
- **Multicore interference.** Every contended atomic operation moves a cache line between cores. Shard data per core where possible, and consider such traffic part of the shared-hardware interference budget.

---

### Verification and Testing

Non-blocking algorithms are notoriously subtle, and published algorithms have contained bugs for years. A credible validation plan uses several layers:

| Technique | What it catches | Tools and notes |
| --- | --- | --- |
| Design review of orderings | Missing acquire/release, wrong linearization point | Document the "happens-before" edge for each handoff |
| Stress testing with randomized delays | Race conditions, lost updates | Run on weakly ordered hardware (Arm), many cores, long durations, with random yields and affinity changes |
| Data-race detectors | Plain-access data races | ThreadSanitizer (Clang/GCC). It finds races but does not prove memory-order sufficiency |
| Systematic model checking under the C/C++ memory model | Ordering bugs in small scenarios | CDSChecker, GenMC, Relacy; Loom for Rust |
| Litmus tests on hardware and models | Memory-model behavior of specific patterns | herd7 and diy toolchains |
| Linearizability checking | Violations of sequential semantics | Record concurrent histories and check them against a sequential specification (for example with Lincheck on the JVM, or a custom Wing–Gong style checker) |
| Formal proof or TLA+/Spin models | Algorithm-level correctness | Used for critical or novel algorithms |
| Timing measurement | Actual worst-case operation time under contention | Measure per-operation latency under adversarial co-runners, record tails, repeat after any firmware or kernel change |

**Test the invariants of the contract**, not only the data. For an SPSC ring, assert in debug builds that only one thread calls `push` and only one calls `pop`, and check that the sequence numbers received are strictly increasing and contiguous (or have only the gaps expected from a documented drop policy).

---

### Case Study: Data Paths in a Mobile Manipulator Controller

**Context.** A 6-axis manipulator on a mobile base runs on a multicore Linux (PREEMPT_RT) application processor. The control tasks and their data flows are as follows (rates and numbers are illustrative).

| Flow | Producer | Consumer | Semantics needed | Chosen mechanism |
| --- | --- | --- | --- | --- |
| Joint state (position, velocity, torque) | Servo loop (1 kHz, isolated core) | State estimator (200 Hz) | Latest value, large struct | Triple buffer (wait-free both sides) |
| Estimated pose | Estimator | Trajectory generator | Latest value, small struct | Seqlock with `try_read` and fall-back to the previous sample |
| Setpoints | Trajectory generator (100 Hz) | Servo loop | Latest value; stale detection | Triple buffer plus sequence number and timestamp in the payload |
| Discrete commands (enable, mode change) | Supervisor | Servo loop | Must not be lost | SPSC ring with a bounded size; a full ring is a fault |
| Telemetry records | Servo loop and estimator | Logger (low priority) | Best effort | One SPSC ring per producer; drop-and-count when full |
| Perception messages | Perception threads (several) | Planner | Every message, variable size | Per-thread SPSC rings of buffer indices, with payloads from an `IndexFreeList` pool |

**Design decisions.**

1. **The servo loop never waits.** All of its interactions are wait-free: it publishes to a triple buffer, reads setpoints from a triple buffer, polls a command ring, and pushes telemetry to a ring that drops on overflow. A stalled logger or planner cannot delay it.
2. **Staleness replaces blocking.** Each payload carries a sequence number and timestamp. If the setpoint is older than a configured limit, the servo loop holds the last safe command for a bounded time and then brakes, instead of waiting.
3. **Single-writer discipline.** Each structure has exactly one writer. The aggregator for perception polls $N$ rings, so its worst-case poll cost is $N$ times the ring `pop` cost.
4. **Allocation-free.** All buffers and pools are created at startup, memory is locked, and stacks are pre-faulted.
5. **Cache layout.** Producer-side and consumer-side indices live on separate cache lines, payload slots are cache-line aligned, and per-thread statistics are padded to prevent false sharing.
6. **Timing budget.** The measured worst-case time of each servo-loop channel operation under adversarial memory stress (for example 0.4 µs with two shared lines touched) is added to $C_i$. The retry-loop terms apply only to the free list, which is used by non-servo threads.
7. **Validation.** ThreadSanitizer and a model-checker run on the SPSC ring and triple buffer in CI, a stress test runs on the Arm target with randomized core affinity, and a long soak test measures servo-loop jitter with all channels active. A sequence-gap monitor logs lost or reordered telemetry.
8. **Residual risk.** Lock-free structures do not protect the loop from interference at the cache and memory-bus level. That is handled separately through core isolation, cache partitioning, and bandwidth regulation. The safety-rated functions run on an independent safety controller rather than relying on this software path.

---

### Choosing a Technique

| Need | Recommended structure | Progress |
| --- | --- | --- |
| Stream between exactly two threads, no loss | SPSC ring | Wait-free |
| Latest value between two threads, large payload | Triple buffer | Wait-free |
| Latest value, small payload, one writer, many readers | Seqlock with stale fallback | Writer wait-free; reader wait-free with fallback |
| Many producers, one consumer, bounded and known | Per-producer SPSC rings | Wait-free |
| Shared pool of preallocated buffers | Index free list with tags | Lock-free (retry bound required) |
| Counters, flags, statistics | Atomic `fetch_add` / relaxed stores | Wait-free on hardware with single-instruction atomics |
| General MPMC with strict worst-case bound | Wait-free or fast-path/slow-path queue, or redesign the data flow | Wait-free |
| Large shared state, read-mostly | RCU or copy-on-write snapshot published through an atomic pointer | Readers wait-free; writers may block on reclamation |

```mermaid
flowchart TD
    A["Data must cross a thread or core boundary"] --> B{"Can the sharing be removed<br/>by redesign or partitioning?"}
    B -->|Yes| Z["Single owner per data item<br/>no synchronization needed"]
    B -->|No| C{"How many writers?"}
    C -->|One| D{"Latest value only,<br/>or every item?"}
    C -->|Several| E{"Producers known in advance?"}
    D -->|Latest value| F["Triple buffer or seqlock<br/>with stale fallback"]
    D -->|Every item| G["SPSC ring<br/>with explicit overflow policy"]
    E -->|Yes| H["One SPSC ring per producer<br/>consumer polls round-robin"]
    E -->|No| I{"Hard real-time bound required?"}
    I -->|Yes| J["Wait-free queue or fast-path/slow-path design<br/>or move work off the RT path"]
    I -->|No| K["Lock-free MPMC queue<br/>with preallocated nodes"]
    F --> L["Check is_lock_free, ordering, alignment"]
    G --> L
    H --> L
    J --> L
    K --> L
    L --> M["Bound WCET incl. coherence misses,<br/>verify on weak-memory hardware, stress test"]
```

---

### Common Pitfalls

- Treating "no mutex" as "wait-free." A lock-free retry loop can starve, and a spin-wait on another thread's flag is a lock in disguise.
- Using `std::atomic<T>` on a type that is not truly lock-free on the target, so the library silently uses an internal lock. Check `is_always_lock_free`.
- Using `seq_cst` everywhere "to be safe" and never reasoning about ordering, or the reverse: using `relaxed` for publication and testing only on x86.
- Letting a high-priority seqlock reader spin while a lower-priority writer is preempted on the same core.
- Violating the **single-producer/single-consumer contract** (for example two producers pushing into an SPSC ring, or a second consumer helping drain it).
- Letting the **producer drop the oldest element** of an SPSC ring, which is a consumer-side operation.
- Ignoring **ABA**, or using version tags that are too short for the update rate between a read and its CAS.
- Dereferencing a node that another thread may have freed (missing safe memory reclamation), or calling `malloc`/`free` on the real-time path.
- **False sharing:** head and tail indices, or per-thread statistics, on the same cache line.
- Atomics that **straddle cache lines** (split locks), or packed structs that misalign atomic members.
- Forgetting that a payload accessed non-atomically while a writer updates it is a **data race**, even when a sequence counter "protects" it.
- Using `compare_exchange_weak` outside a loop, or ignoring its spurious failures in retry bounds.
- Assuming that a structure proven on a uniprocessor (preemption-count retry bound) remains bounded on multicore.
- Unbounded **backoff** or yielding in the real-time path, which reintroduces jitter.
- Testing only on x86, only with few threads, or only for short durations.
- Copying a published algorithm without checking that its assumptions (garbage collector, sequentially consistent memory, unlimited allocation) hold in a real-time C or C++ environment.

---

### Validation Checklist

1. **Contract documentation:** for each shared object, state the number and identity of producers and consumers, the semantics (queue or latest value), the overflow or staleness policy, and the linearization points.
2. **Compile-time checks:** `static_assert` on `is_always_lock_free`, power-of-two sizes, trivially copyable payloads, and alignment.
3. **Memory-order review:** list every handoff and its acquire/release pair; run a model checker on the core protocol.
4. **Dynamic analysis:** ThreadSanitizer in CI; randomized stress tests on weakly ordered hardware.
5. **Timing:** measure operation latency distributions under adversarial co-runners and include the coherence-miss cost in $C_i$; run response time analysis with retry terms for lock-free objects.
6. **Fault injection:** stop or slow the consumer or producer and confirm that the other side continues within its bounds (drop, stale data, or fault state as designed).
7. **Runtime monitoring:** sequence-number gaps, drop counters, and staleness counters feed the supervisor.
8. **Regression control:** re-run the full test set after any compiler, library, kernel, or hardware change, since ordering bugs and performance can both change.

---

**Conclusion**

Lock-free and wait-free techniques remove the lock holder from the critical path, which eliminates priority inversion and lock-induced stalls and makes the progress of a task independent of the scheduling of its peers. The distinction between progress classes matters for real-time systems: lock-free algorithms guarantee only system-wide progress and need an explicit retry bound (a preemption count on a uniprocessor, an update-rate bound on multicore), while wait-free algorithms give each operation a step bound. The most dependable practice is to avoid shared writers in the first place: single-producer/single-consumer rings, triple buffers, per-producer channels, and tagged index pools covers most robotics data paths with a few instructions per operation. Their correctness rests on precise memory ordering, aligned and padded data, preallocated memory, explicit overflow and staleness policies, and verification on weakly ordered hardware, and their timing must still account for cache-coherence interference. Combined with core isolation and bounded sharing, these techniques let a high-rate control loop exchange data with slower, less trusted components without ever waiting for them.

**Related Topics**

- Priority Inversion and Resource Sharing Protocols (the blocking-based alternative)
- Response Time and Schedulability Analysis with retry terms for lock-free objects
- Multicore Scheduling and Interference (coherence traffic and shared-hardware bounds)
- The C++ and Rust memory models, and weak-memory litmus testing
- Hazard pointers, epoch-based reclamation, and RCU
- Wait-free universal constructions and helping mechanisms
- Real-time-safe logging and tracing architectures
- Real-time memory management and deterministic allocators
- Mixed Criticality Systems and one-way, bounded communication across criticality levels
- Jitter and Latency Measurement of inter-thread communication paths
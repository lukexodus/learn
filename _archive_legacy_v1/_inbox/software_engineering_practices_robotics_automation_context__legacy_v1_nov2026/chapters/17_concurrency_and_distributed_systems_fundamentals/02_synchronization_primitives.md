## Synchronization Primitives


Synchronization primitives are the building blocks that coordinate concurrent activities: threads, processes, interrupt handlers, RTOS tasks, and distributed nodes. They serve two purposes. They enforce *mutual exclusion*, so shared state is modified by one activity at a time, and they enforce *ordering and signaling*, so one activity waits for another to produce data, reach a state, or finish. In robotics and automation they decide whether a 1 kHz control loop meets its deadline while a perception thread shares state with it, whether an interrupt handler can safely hand an encoder sample to a task, and whether two robots can be prevented from entering the same elevator. This reference covers hardware foundations, locks, signaling primitives, lock-free techniques, real-time hazards, RTOS and embedded usage, inter-process and distributed coordination, language support, verification, and selection guidance.

### Fundamentals

#### Why Synchronization Is Needed

A *race condition* exists when the result of a computation depends on the relative timing of concurrent activities. A *data race* is the narrower, precisely defined case: two activities access the same memory location concurrently, at least one access is a write, and no synchronization orders them. In C and C++ a data race is undefined behavior, so the compiler and CPU may reorder, cache in registers, duplicate, or split the accesses.

A *critical section* is a region of code that accesses shared state and must not be executed by more than one activity at a time. A correct mutual-exclusion mechanism provides:

| Property | Kind | Meaning |
| --- | --- | --- |
| Mutual exclusion | Safety | At most one activity is in the critical section |
| Deadlock freedom | Liveness | If activities are trying to enter, some activity eventually enters |
| Starvation freedom | Liveness | Every activity that tries eventually enters |
| Bounded waiting | Real-time | There is an upper limit on how many others enter ahead of a waiting activity |
| Bounded blocking time | Real-time | The time a high-priority activity is delayed by lower-priority ones has a provable upper limit |

Standard OS mutexes give the first property. Real-time systems also need the last two, which is why primitive selection in robotics differs from general application programming.

**Example**

```cpp
#include <cstdio>
#include <mutex>
#include <thread>

long g_unsafe = 0;           // BUG: data race, undefined behavior
long g_safe   = 0;
std::mutex g_mtx;

int main()
{
    auto work = [] {
        for (int i = 0; i < 1000000; ++i) {
            ++g_unsafe;                                   // unsynchronized read-modify-write
            std::lock_guard<std::mutex> lk(g_mtx);
            ++g_safe;                                     // protected
        }
    };
    std::thread a(work), b(work);
    a.join(); b.join();
    std::printf("unsafe=%ld safe=%ld\n", g_unsafe, g_safe);
}
```

**Output**

The `unsafe` value varies from run to run, and the compiler may even optimize the race into something surprising.

```text
unsafe=1367742 safe=2000000
```

#### Hardware Foundations

Every software primitive rests on a few hardware capabilities.

| Capability | Examples | Role |
| --- | --- | --- |
| Atomic read-modify-write | x86 `LOCK`-prefixed instructions and `XCHG`, Arm LSE `CAS`/`LDADD`, RISC-V `AMO*` | Basis of locks, counters, and lock-free structures |
| Load-linked / store-conditional | Arm `LDREX`/`STREX` (Cortex-M3 and above, Cortex-A), RISC-V `LR`/`SC` | Builds compare-and-swap and other atomics on RISC-style cores |
| Memory barriers (fences) | x86 `MFENCE`, Arm `DMB`/`DSB`/`ISB`, RISC-V `FENCE` | Constrain reordering of memory accesses |
| Cache coherence | MESI-family protocols | Make a write by one core visible to others, at the cost of moving cache lines |
| Interrupt masking | Arm `CPSID`, `BASEPRI`, x86 `CLI` | Single-core exclusion against interrupt handlers |

Important architectural differences:

- x86 uses a *total store order* (TSO) model. Stores are not reordered with other stores and loads are not reordered with other loads, but a store may be reordered after a later load.
- Arm and RISC-V use weaker models that allow more reordering. Code that accidentally works on x86 can fail on an Arm-based robot controller. Correct use of acquire/release semantics (below) is what makes code portable.
- Arm Cortex-M0 and M0+ (ARMv6-M) have no exclusive-access instructions, so atomic operations there rely on disabling interrupts or on library support. [Verify against the specific device reference manual.]
- `volatile` in C and C++ is not a synchronization tool. It prevents the compiler from optimizing away accesses to hardware registers and provides neither atomicity nor inter-thread ordering.

#### Visibility and Happens-Before

The *happens-before* relation is what makes one activity's writes visible to another. If operation A happens-before operation B, then A's effects are visible to B. Synchronization primitives establish these edges:

| Release-side action | Acquire-side action | Result |
| --- | --- | --- |
| Mutex unlock | Next lock of the same mutex | Everything written in the previous critical section is visible |
| Atomic store with release | Atomic load with acquire that reads that value | Everything written before the store is visible after the load |
| Semaphore post / condition notify (with mutex) | Corresponding wait that returns | The signaled state is visible |
| Thread creation / `join` | Thread start / return from `join` | Setup data and results are visible |

#### Taxonomy of Primitives

| Category | Primitives | Main question answered |
| --- | --- | --- |
| Mutual exclusion | Spinlock, mutex, recursive mutex, reader-writer lock, seqlock | Who may touch this data right now? |
| Signaling | Condition variable, semaphore, event/flag, eventfd, task notification | Has something happened that I must wait for? |
| Rendezvous | Latch, barrier | Have all participants reached this point? |
| Lock-free | Atomics, CAS loops, SPSC rings, triple buffers | Can I share data without anyone blocking? |
| Data hand-off | Message queue, channel, mailbox | How do I pass ownership of a message? |
| Interrupt-level | Interrupt masking, deferred processing, `FromISR` APIs | How do handlers and tasks share state? |
| Distributed | Leases, fencing tokens, consensus-backed locks | How do separate machines exclude each other? |

### Mutual Exclusion Primitives

#### Spinlocks

A spinlock busy-waits (loops reading an atomic variable) until the lock is free. There is no context switch, so acquisition can take tens of nanoseconds, but the waiting CPU does no useful work.

| Variant | Behavior | Notes |
| --- | --- | --- |
| Test-and-set (TAS) | Every spin iteration does an atomic exchange | Generates heavy cache-line traffic |
| Test-and-test-and-set (TTAS) | Spins on a plain load, attempts the exchange only when the lock looks free | Much less coherence traffic |
| Ticket lock | Each waiter takes a ticket number and waits for its turn | FIFO-fair, bounded waiting |
| MCS / CLH queue lock | Each waiter spins on its own cache line | Scales on many cores |

**Example**

```cpp
#include <atomic>

#if defined(__x86_64__) || defined(__i386__)
  #define CPU_RELAX() __builtin_ia32_pause()
#elif defined(__aarch64__) || defined(__arm__)
  #define CPU_RELAX() asm volatile("yield" ::: "memory")
#else
  #define CPU_RELAX() ((void)0)
#endif

class SpinLock {
public:
    void lock() noexcept
    {
        for (;;) {
            if (!locked_.exchange(true, std::memory_order_acquire)) return;
            while (locked_.load(std::memory_order_relaxed)) CPU_RELAX();   // spin on a cached read
        }
    }
    bool try_lock() noexcept
    {
        return !locked_.load(std::memory_order_relaxed) &&
               !locked_.exchange(true, std::memory_order_acquire);
    }
    void unlock() noexcept { locked_.store(false, std::memory_order_release); }

private:
    std::atomic<bool> locked_{false};
};
```

**Key Points**

- In user space, a spinlock is dangerous whenever the lock holder can be preempted. If the holder is descheduled, every waiter burns its time slice spinning. A high-priority `SCHED_FIFO` thread spinning for a lock held by a preempted lower-priority thread on the same core can livelock the system.
- User-space spinlocks are acceptable only for very short critical sections, with threads pinned to dedicated cores and no possibility of preemption of the holder by a waiter.
- The Linux kernel uses spinlocks together with disabling preemption (and interrupts when an interrupt handler also takes the lock). Under the PREEMPT_RT patch set, most kernel `spinlock_t` locks become sleeping, priority-inheriting locks, and `raw_spinlock_t` remains a true spinning lock. This matters to driver authors. [Exact conversion rules depend on kernel version.]

#### Mutexes

A mutex blocks the caller (puts it to sleep) when the lock is held, and wakes one waiter on unlock. On Linux, the fast path is a user-space atomic operation and the kernel is involved only under contention, through the `futex` system call.

**Example**: a minimal futex-based mutex (educational only)

```cpp
#include <atomic>
#include <cstdint>
#include <linux/futex.h>
#include <sys/syscall.h>
#include <unistd.h>

// States: 0 = unlocked, 1 = locked, 2 = locked with possible waiters.
class FutexMutex {
public:
    void lock()
    {
        uint32_t c = 0;
        if (s_.compare_exchange_strong(c, 1, std::memory_order_acquire, std::memory_order_relaxed))
            return;                                          // uncontended fast path: no syscall
        if (c != 2) c = s_.exchange(2, std::memory_order_acquire);
        while (c != 0) {
            futex(FUTEX_WAIT_PRIVATE, 2);                    // sleep while the value is still 2
            c = s_.exchange(2, std::memory_order_acquire);
        }
    }
    void unlock()
    {
        if (s_.exchange(0, std::memory_order_release) == 2)  // someone may be sleeping
            futex(FUTEX_WAKE_PRIVATE, 1);
    }

private:
    long futex(int op, uint32_t val)
    {
        return syscall(SYS_futex, reinterpret_cast<uint32_t*>(&s_), op, val, nullptr, nullptr, 0);
    }
    std::atomic<uint32_t> s_{0};
};
```

This version has no priority inheritance, no timeouts, and no error handling. Production code should use `pthread_mutex_t` or `std::mutex`. The example shows why uncontended locking is cheap and why contention costs a system call plus a context switch.

**POSIX mutex attributes**

| Attribute | Values | Purpose |
| --- | --- | --- |
| Type | `PTHREAD_MUTEX_NORMAL`, `ERRORCHECK`, `RECURSIVE`, `DEFAULT` | `ERRORCHECK` reports self-deadlock and wrong-thread unlock, `RECURSIVE` permits re-locking by the owner |
| Process sharing | `PTHREAD_PROCESS_PRIVATE` / `PTHREAD_PROCESS_SHARED` | Shared mutexes live in shared memory and synchronize across processes |
| Robustness | `PTHREAD_MUTEX_STALLED` / `PTHREAD_MUTEX_ROBUST` | A robust mutex returns `EOWNERDEAD` if the owner died holding it |
| Protocol | `PTHREAD_PRIO_NONE` / `PTHREAD_PRIO_INHERIT` / `PTHREAD_PRIO_PROTECT` | Priority-inversion control (see the real-time section) |
| Priority ceiling | `pthread_mutexattr_setprioceiling` | Ceiling for `PRIO_PROTECT` mutexes |

```cpp
#include <pthread.h>

// A C++ lockable with priority inheritance, usable with std::lock_guard / std::scoped_lock.
class PiMutex {
public:
    PiMutex()
    {
        pthread_mutexattr_t a;
        pthread_mutexattr_init(&a);
        pthread_mutexattr_setprotocol(&a, PTHREAD_PRIO_INHERIT);
        pthread_mutex_init(&m_, &a);
        pthread_mutexattr_destroy(&a);
    }
    ~PiMutex() { pthread_mutex_destroy(&m_); }
    PiMutex(const PiMutex&) = delete;
    PiMutex& operator=(const PiMutex&) = delete;

    void lock()     { pthread_mutex_lock(&m_); }
    bool try_lock() { return pthread_mutex_trylock(&m_) == 0; }
    void unlock()   { pthread_mutex_unlock(&m_); }

private:
    pthread_mutex_t m_;
};
```

**C++ mutex family and RAII wrappers**

| Type | Purpose |
| --- | --- |
| `std::mutex`, `std::timed_mutex` | Exclusive lock, optional timed acquisition |
| `std::recursive_mutex` | Re-lockable by the owner (usually a design smell) |
| `std::shared_mutex` (C++17) | Reader-writer lock |
| `std::lock_guard` | Lock for a scope |
| `std::unique_lock` | Movable, supports deferred/timed locking, required by condition variables |
| `std::scoped_lock` (C++17) | Locks several mutexes with a deadlock-avoidance algorithm |
| `std::shared_lock` | Shared ownership of a `shared_mutex` |
| `std::call_once`, function-local statics | Thread-safe one-time initialization |

**Key Points**

- Always lock with RAII wrappers so every exit path (including exceptions and early returns) unlocks.
- Keep critical sections short and free of I/O, allocation, logging, callbacks, and calls into code you do not control. Copy the data out under the lock, then work on the copy.
- Default `std::mutex` on Linux does not guarantee priority inheritance. For locks shared with real-time threads, use a `PTHREAD_PRIO_INHERIT` mutex.
- Timed acquisition (`try_lock_for`, `pthread_mutex_timedlock`) lets a non-critical path give up instead of hanging. `pthread_mutex_timedlock` uses `CLOCK_REALTIME`, and `pthread_mutex_clocklock` (glibc 2.30 and later) accepts `CLOCK_MONOTONIC`, which is safer when the wall clock may be adjusted.
- A recursive mutex hides unclear ownership. If a function needs the lock, define an internal "already locked" variant and call it, instead of re-locking.

#### Reader-Writer Locks

A reader-writer lock allows many concurrent readers or one exclusive writer.

| Concern | Detail |
| --- | --- |
| Fairness | Reader-preferring locks can starve writers, writer-preferring locks can starve readers. `std::shared_mutex` leaves the policy implementation-defined, and `pthread_rwlock` offers implementation-specific preference attributes. |
| Overhead | Acquiring the read side still writes to a shared counter, so many readers contend on one cache line. A reader-writer lock is often slower than a plain mutex for short read sections. |
| Real-time | Reader inheritance of priority is complicated and often absent. Treat reader-writer locks as unsuitable for hard real-time paths unless your RTOS documents bounded behavior. |

For "one writer, many readers of the latest value", seqlocks, triple buffers, and read-copy-update (described below) are usually better choices.

### Signaling and Coordination Primitives

#### Condition Variables

A condition variable lets a thread sleep until a predicate over shared state becomes true. It is always used together with a mutex that protects the state the predicate reads.

Rules:

1. Always wait with a predicate (`cv.wait(lock, pred)`), because wake-ups can be spurious and because another thread may consume the state between notification and wake-up.
2. Modify the predicate's state while holding the mutex, even if the state is an atomic variable. Otherwise a notification can be lost between the waiter's check and its sleep.
3. Notify after updating, and optionally after releasing the mutex to avoid waking a thread that immediately blocks on it.
4. `notify_one` wakes one waiter and `notify_all` wakes all. Use `notify_all` when different waiters wait on different predicates of the same condition variable.

```mermaid
sequenceDiagram
    participant C as Consumer
    participant P as Producer
    Note over C,P: Buggy pattern: predicate checked without holding the mutex
    C->>C: check ready, sees false
    P->>P: set ready to true
    P->>C: notify, but nobody is waiting yet
    C->>C: begin wait and sleep, wake-up was lost
    Note over C,P: Correct pattern: check and wait happen under the mutex
    C->>C: lock, check predicate, wait atomically releases the lock
    P->>P: lock, set ready, unlock, notify
    C->>C: wakes, reacquires the lock, re-checks predicate
```

**Example**: bounded blocking queue with shutdown

```cpp
#include <condition_variable>
#include <cstdio>
#include <deque>
#include <mutex>
#include <optional>
#include <thread>

template <typename T>
class BlockingQueue {
public:
    explicit BlockingQueue(std::size_t capacity) : cap_(capacity) {}

    bool push(T v)                                   // false if the queue was closed
    {
        std::unique_lock<std::mutex> lk(m_);
        not_full_.wait(lk, [&] { return q_.size() < cap_ || closed_; });
        if (closed_) return false;
        q_.push_back(std::move(v));
        lk.unlock();
        not_empty_.notify_one();
        return true;
    }

    std::optional<T> pop()                           // nullopt when closed and drained
    {
        std::unique_lock<std::mutex> lk(m_);
        not_empty_.wait(lk, [&] { return !q_.empty() || closed_; });
        if (q_.empty()) return std::nullopt;
        T v = std::move(q_.front());
        q_.pop_front();
        lk.unlock();
        not_full_.notify_one();
        return v;
    }

    void close()
    {
        { std::lock_guard<std::mutex> lk(m_); closed_ = true; }
        not_empty_.notify_all();
        not_full_.notify_all();
    }

private:
    std::mutex m_;
    std::condition_variable not_empty_, not_full_;
    std::deque<T> q_;
    std::size_t cap_;
    bool closed_ = false;
};

int main()
{
    BlockingQueue<int> q(2);
    std::thread producer([&] { for (int i = 0; i < 5; ++i) q.push(i); q.close(); });
    std::thread consumer([&] { while (auto v = q.pop()) std::printf("got %d\n", *v); });
    producer.join();
    consumer.join();
}
```

**Output**

```text
got 0
got 1
got 2
got 3
got 4
```

**Key Points**

- A queue with a mutex and condition variables is an appropriate hand-off between non-real-time threads (a logger, uploader, or planner worker). It should not sit in the path of a hard real-time loop, because the loop can block on the mutex and the condition-variable path involves system calls and allocation.
- The clock used by timed waits matters. Set `CLOCK_MONOTONIC` with `pthread_condattr_setclock` for POSIX condition variables, so that a wall-clock adjustment does not shorten or lengthen a timeout. `std::condition_variable::wait_for` with `steady_clock` is the C++ equivalent, though the underlying implementation varies by library version.
- Priority-inheritance behavior of condition-variable waits is implementation-dependent [Unverified across C library versions]. If real-time threads must be woken by other threads, verify the behavior on the target, or use a mechanism with documented semantics such as an RTOS event object.

#### Semaphores

A counting semaphore holds a non-negative count. `wait` (P) decrements it, blocking at zero, and `post` (V) increments it and wakes a waiter. A binary semaphore is restricted to 0 and 1.

| Property | Mutex | Semaphore |
| --- | --- | --- |
| Ownership | The locking thread must unlock | Any thread may post |
| Main use | Mutual exclusion | Signaling, counting resources |
| Priority inheritance | Possible | Not applicable (no owner) |
| Usable from signal/interrupt handlers | No | `post` yes (POSIX `sem_post` is async-signal-safe, RTOS `FromISR` variants) |

Typical uses: signaling a worker from another thread or a handler, limiting concurrency (for example at most two inference jobs on an accelerator), and counting free slots in a pool.

**Example**: clean shutdown from a signal handler using `sem_post`

```c
#include <errno.h>
#include <semaphore.h>
#include <signal.h>
#include <stdio.h>

static sem_t g_stop;

static void on_signal(int sig)
{
    (void)sig;
    sem_post(&g_stop);              /* async-signal-safe, unlike pthread_mutex_lock or printf */
}

int main(void)
{
    sem_init(&g_stop, 0, 0);

    struct sigaction sa = { .sa_handler = on_signal };
    sigemptyset(&sa.sa_mask);
    sigaction(SIGINT, &sa, NULL);
    sigaction(SIGTERM, &sa, NULL);

    /* start worker threads here */

    while (sem_wait(&g_stop) == -1 && errno == EINTR) { /* retry when interrupted */ }

    /* command safe state, join workers */
    puts("shutting down");
    return 0;
}
```

C++20 provides `std::counting_semaphore<N>` and `std::binary_semaphore` with `acquire`, `try_acquire_for`, and `release`.

**Key Points**

- Semaphores have no owner, so the OS cannot apply priority inheritance to them. Do not use a binary semaphore as a mutex for data shared with real-time threads.
- A semaphore signals that "something happened", but it does not carry or protect the data. Pair it with a data structure that has its own safe hand-off.
- `sem_timedwait` uses `CLOCK_REALTIME`. `sem_clockwait` (glibc 2.30 and later) accepts a clock argument.

#### Events, Latches, and Barriers

| Primitive | Semantics | Robotics use |
| --- | --- | --- |
| Event / flag | Set, clear, wait until set | "Calibration done", "drive enabled" |
| Latch (`std::latch`) | One-shot countdown, releases all waiters at zero | Start the control loop only after all threads finished initialization |
| Barrier (`std::barrier`) | Reusable rendezvous at each phase | Phase-locked parallel stages (for example per-frame sensor processing) |
| `eventfd` | Kernel counter readable through `read`, works with `poll`/`epoll` | Wake an event loop from another thread or process |
| Atomic wait/notify (C++20) | `atomic::wait`, `notify_one`, `notify_all` | Lightweight flag waits without a separate mutex |

**Example**: start all real-time threads together after pre-faulting

```cpp
#include <latch>
#include <thread>
#include <vector>

void prefault_and_lock();            // mlockall, touch stack and buffers
void control_loop(int id);

int main()
{
    constexpr int kThreads = 3;
    std::latch ready(kThreads);

    std::vector<std::jthread> threads;
    for (int i = 0; i < kThreads; ++i) {
        threads.emplace_back([&ready, i] {
            prefault_and_lock();
            ready.arrive_and_wait();      // nobody starts until everybody is prepared
            control_loop(i);
        });
    }
}
```

#### Message Queues and Channels

A queue combines data transfer and synchronization. POSIX message queues (`mq_*`), UNIX domain sockets, pipes, RTOS queues, and language channels (Go, Rust `mpsc`) copy messages between activities, which makes ownership and lifetime explicit. Bounded queues also provide backpressure, and you must choose an overflow policy: block, drop newest, or overwrite oldest. For real-time senders, blocking is usually forbidden, so the policy must be drop or overwrite with a counter that records losses.

### Lock-Free Techniques

#### Atomics and Memory Orders

C++ `std::atomic<T>` provides indivisible operations with selectable ordering.

| `memory_order` | Guarantee | Typical use |
| --- | --- | --- |
| `relaxed` | Atomicity only | Statistics counters, flags that publish nothing |
| `acquire` (load) | Later accesses cannot move before it | Consumer side of a hand-off |
| `release` (store) | Earlier accesses cannot move after it | Producer side of a hand-off |
| `acq_rel` (read-modify-write) | Both | Ownership exchange |
| `seq_cst` | One global order over all `seq_cst` operations | Default, easiest to reason about |

A release-store read by an acquire-load creates a happens-before edge, so everything the producer wrote before the store is visible after the load. `std::atomic<T>::is_lock_free()` (or `is_always_lock_free`) reveals whether an atomic type uses hardware instructions or an internal lock. A 24-byte struct wrapped in `std::atomic` typically uses a hidden lock, which defeats its purpose in a real-time path.

#### Compare-and-Swap Loops and the ABA Problem

```cpp
#include <atomic>

// Lock-free "store the maximum": retry until no other thread interfered.
void atomic_max(std::atomic<int>& target, int value)
{
    int cur = target.load(std::memory_order_relaxed);
    while (cur < value &&
           !target.compare_exchange_weak(cur, value,
                                         std::memory_order_acq_rel,
                                         std::memory_order_relaxed)) {
        // on failure, cur now holds the latest value, and the loop re-evaluates
    }
}
```

The *ABA problem* occurs when a value changes from A to B and back to A between a thread's read and its compare-and-swap, so the CAS succeeds although the structure changed. It typically afflicts lock-free stacks and free lists that reuse nodes. Mitigations include tagged pointers (version counters), hazard pointers, epoch-based reclamation, and avoiding node reuse by using preallocated index-based pools with generation counters.

#### Progress Guarantees

| Guarantee | Meaning | Real-time value |
| --- | --- | --- |
| Blocking (lock-based) | A stalled lock holder can stall everyone | Needs priority protocols and bounded critical sections |
| Obstruction-free | A thread finishes if it runs alone | Weak |
| Lock-free | Some thread always makes progress, individual threads may retry indefinitely | Good throughput, per-operation bound absent |
| Wait-free | Every thread finishes in a bounded number of its own steps | Strongest, preferred for hard real-time |

Lock-free does not mean faster. Under contention, CAS retries and cache-line bouncing can cost more than a mutex. Its advantage for real-time systems is the absence of priority inversion and lock-holder preemption.

#### Seqlock: Latest-Value Publication from a Single Writer

A seqlock protects a small block of data with a sequence counter. The writer makes the counter odd, writes, then makes it even. A reader copies the data and accepts the copy only if the counter was even and unchanged.

```cpp
#include <atomic>
#include <cstdint>
#include <cstring>
#include <type_traits>

// Single writer, any number of readers. Payload is accessed as relaxed atomic words
// so that the concurrent access is well-defined in the C++ memory model.
template <typename T>
class SeqLock {
    static_assert(std::is_trivially_copyable_v<T>, "payload must be trivially copyable");
    static constexpr std::size_t kWords = (sizeof(T) + 7) / 8;

public:
    void write(const T& v) noexcept
    {
        std::uint64_t w[kWords] = {};
        std::memcpy(w, &v, sizeof(T));
        const std::uint32_t s = seq_.load(std::memory_order_relaxed);
        seq_.store(s + 1, std::memory_order_relaxed);             // odd: write in progress
        std::atomic_thread_fence(std::memory_order_release);
        for (std::size_t i = 0; i < kWords; ++i)
            data_[i].store(w[i], std::memory_order_relaxed);
        seq_.store(s + 2, std::memory_order_release);             // even: stable
    }

    // Returns false if maxRetries attempts all overlapped a write (caller reuses old data).
    bool read(T& out, int maxRetries = 8) const noexcept
    {
        for (int r = 0; r < maxRetries; ++r) {
            const std::uint32_t s0 = seq_.load(std::memory_order_acquire);
            if (s0 & 1u) continue;
            std::uint64_t w[kWords];
            for (std::size_t i = 0; i < kWords; ++i)
                w[i] = data_[i].load(std::memory_order_relaxed);
            std::atomic_thread_fence(std::memory_order_acquire);
            if (seq_.load(std::memory_order_relaxed) == s0) {
                std::memcpy(&out, w, sizeof(T));
                return true;
            }
        }
        return false;
    }

private:
    alignas(64) std::atomic<std::uint32_t> seq_{0};
    alignas(64) std::atomic<std::uint64_t> data_[kWords]{};
};
```

**Key Points**

- The writer never blocks, and readers retry. If the writer can be preempted in the middle of a write by a reader of higher priority on the same core, the reader spins until the writer runs again. Bound the retries (as above) or ensure the writer cannot be preempted by its readers.
- Seqlocks fit small, frequently updated state such as a pose, a joint vector, or a timestamped sensor sample. They do not fit data containing pointers that readers dereference.

#### Read-Copy-Update and Epoch-Based Reclamation

*Read-copy-update* (RCU) lets readers access a structure without locks while writers publish a new version through an atomic pointer swap. Old versions are freed only after all readers that might see them have finished (a *grace period*). The Linux kernel uses RCU extensively, and user-space variants exist (for example liburcu). It suits read-mostly configuration data, such as a parameter set or a calibration table, that a real-time reader consumes and a non-real-time thread updates, provided the reclamation work is done outside the real-time thread.

### Real-Time Synchronization Hazards

#### Priority Inversion

*Priority inversion* occurs when a high-priority task H is delayed by a lower-priority task L holding a lock that H needs. It becomes *unbounded* when a medium-priority task M, which does not use the lock at all, preempts L and keeps it from releasing the lock. The 1997 Mars Pathfinder resets are the classic case: a low-priority task held a mutex needed by a high-priority bus-management task while medium-priority tasks ran, triggering a watchdog reset. The fix was to enable priority inheritance on that mutex.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 400" width="760" height="400" font-family="Arial, Helvetica, sans-serif" font-size="11">
<title>Priority Inversion and Priority Inheritance Timeline (svg_diagram)</title>
<rect x="0" y="0" width="760" height="400" fill="#ffffff" />
<text x="380" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">Priority Inversion and Priority Inheritance Timeline (svg_diagram)</text>

<text x="20" y="44" font-weight="bold" fill="`#111111`">Without priority inheritance: H is delayed by M for 5 of its 6 blocked time units</text>

<path d="M130 52V156 M180 52V156 M230 52V156 M280 52V156 M330 52V156 M380 52V156 M430 52V156 M480 52V156 M530 52V156 M580 52V156 M630 52V156 M680 52V156 M730 52V156" stroke="`#dddddd`" stroke-width="1" fill="none" />

<text x="20" y="73" fill="`#111111`">H (high)</text>

<text x="20" y="107" fill="`#111111`">M (medium)</text>

<text x="20" y="141" fill="`#111111`">L (low)</text>

<rect x="230" y="56" width="50" height="26" fill="`#cfe3ff`" stroke="`#1f5fa8`" />

<text x="255" y="73" text-anchor="middle" fill="`#111111`">run</text>

<rect x="280" y="56" width="300" height="26" fill="`#fde2e2`" stroke="`#b00020`" stroke-dasharray="4,3" />

<text x="430" y="73" text-anchor="middle" fill="`#111111`">H blocked on the lock (6 units)</text>

<rect x="580" y="56" width="50" height="26" fill="`#ffd9a0`" stroke="`#b36b00`" />

<text x="605" y="73" text-anchor="middle" fill="`#111111`">CS</text>

<rect x="630" y="56" width="50" height="26" fill="`#cfe3ff`" stroke="`#1f5fa8`" />

<text x="655" y="73" text-anchor="middle" fill="`#111111`">run</text>

<rect x="280" y="90" width="250" height="26" fill="`#cfe3ff`" stroke="`#1f5fa8`" />

<text x="405" y="107" text-anchor="middle" fill="`#111111`">M runs, preempting L</text>

<rect x="130" y="124" width="50" height="26" fill="`#cfe3ff`" stroke="`#1f5fa8`" />

<text x="155" y="141" text-anchor="middle" fill="`#111111`">run</text>

<rect x="180" y="124" width="50" height="26" fill="`#ffd9a0`" stroke="`#b36b00`" />

<text x="205" y="141" text-anchor="middle" fill="`#111111`">CS</text>

<rect x="530" y="124" width="50" height="26" fill="`#ffd9a0`" stroke="`#b36b00`" />

<text x="555" y="141" text-anchor="middle" fill="`#111111`">CS</text>

<line x1="130" y1="158" x2="730" y2="158" stroke="`#333333`" stroke-width="1" />

<text y="172" text-anchor="middle" fill="`#111111`"><tspan x="130">0</tspan><tspan x="180">1</tspan><tspan x="230">2</tspan><tspan x="280">3</tspan><tspan x="330">4</tspan><tspan x="380">5</tspan><tspan x="430">6</tspan><tspan x="480">7</tspan><tspan x="530">8</tspan><tspan x="580">9</tspan><tspan x="630">10</tspan><tspan x="680">11</tspan><tspan x="730">12</tspan></text>

<text x="20" y="204" font-weight="bold" fill="`#111111`">With priority inheritance: L runs at H's priority while holding the lock, so H is blocked for 1 unit</text>

<path d="M130 212V316 M180 212V316 M230 212V316 M280 212V316 M330 212V316 M380 212V316 M430 212V316 M480 212V316 M530 212V316 M580 212V316 M630 212V316 M680 212V316 M730 212V316" stroke="`#dddddd`" stroke-width="1" fill="none" />

<text x="20" y="233" fill="`#111111`">H (high)</text>

<text x="20" y="267" fill="`#111111`">M (medium)</text>

<text x="20" y="301" fill="`#111111`">L (low)</text>

<rect x="230" y="216" width="50" height="26" fill="`#cfe3ff`" stroke="`#1f5fa8`" />

<text x="255" y="233" text-anchor="middle" fill="`#111111`">run</text>

<rect x="280" y="216" width="50" height="26" fill="`#fde2e2`" stroke="`#b00020`" stroke-dasharray="4,3" />

<text x="305" y="233" text-anchor="middle" fill="`#111111`">blk</text>

<rect x="330" y="216" width="50" height="26" fill="`#ffd9a0`" stroke="`#b36b00`" />

<text x="355" y="233" text-anchor="middle" fill="`#111111`">CS</text>

<rect x="380" y="216" width="50" height="26" fill="`#cfe3ff`" stroke="`#1f5fa8`" />

<text x="405" y="233" text-anchor="middle" fill="`#111111`">run</text>

<text x="285" y="267" fill="`#555555`" font-size="10">M ready, waits</text>

<rect x="430" y="250" width="250" height="26" fill="`#cfe3ff`" stroke="`#1f5fa8`" />

<text x="555" y="267" text-anchor="middle" fill="`#111111`">M runs after H completes</text>

<rect x="130" y="284" width="50" height="26" fill="`#cfe3ff`" stroke="`#1f5fa8`" />

<text x="155" y="301" text-anchor="middle" fill="`#111111`">run</text>

<rect x="180" y="284" width="50" height="26" fill="`#ffd9a0`" stroke="`#b36b00`" />

<text x="205" y="301" text-anchor="middle" fill="`#111111`">CS</text>

<rect x="280" y="284" width="50" height="26" fill="`#ffd9a0`" stroke="`#b36b00`" />

<text x="305" y="301" text-anchor="middle" fill="`#111111`">CS*</text>

<line x1="130" y1="318" x2="730" y2="318" stroke="`#333333`" stroke-width="1" />

<text y="332" text-anchor="middle" fill="`#111111`"><tspan x="130">0</tspan><tspan x="180">1</tspan><tspan x="230">2</tspan><tspan x="280">3</tspan><tspan x="330">4</tspan><tspan x="380">5</tspan><tspan x="430">6</tspan><tspan x="480">7</tspan><tspan x="530">8</tspan><tspan x="580">9</tspan><tspan x="630">10</tspan><tspan x="680">11</tspan><tspan x="730">12</tspan></text>

<rect x="20" y="350" width="16" height="12" fill="#cfe3ff" stroke="#1f5fa8" />
<text x="42" y="360" fill="#111111">Running</text>
<rect x="120" y="350" width="16" height="12" fill="#ffd9a0" stroke="#b36b00" />
<text x="142" y="360" fill="#111111">Running inside the critical section (CS)</text>
<rect x="400" y="350" width="16" height="12" fill="#fde2e2" stroke="#b00020" stroke-dasharray="3,2" />
<text x="422" y="360" fill="#111111">Blocked on the lock</text>
<text x="20" y="386" fill="#111111">CS* = L executes its critical section at the inherited (H) priority. Time axis in arbitrary units.</text>
</svg>

**Protocols**

| Protocol | Mechanism | Properties |
| --- | --- | --- |
| Priority inheritance (PI) | The lock owner temporarily runs at the highest priority among its waiters | Transitive across chains of locks, bounded blocking, does not prevent deadlock |
| Immediate priority ceiling / priority protect (PCP variants, POSIX `PTHREAD_PRIO_PROTECT`) | Each lock has a ceiling equal to the highest priority of any task that uses it, and the owner runs at the ceiling while holding it | A job is blocked at most once by one lower-priority critical section, and deadlock among ceiling-protected locks is avoided when ceilings are correct |
| Stack Resource Policy (SRP) | Ceiling-style protocol for EDF and fixed priority, blocking happens before a job starts | Used in some RTOS and Ada-like models |
| Non-blocking design | No lock is shared between real-time and non-real-time code | Removes the problem |

On Linux, `PTHREAD_PRIO_INHERIT` maps to kernel PI futexes (`FUTEX_LOCK_PI`). `PTHREAD_PRIO_PROTECT` is implemented by the C library adjusting thread priority and has more overhead. Behavior and performance vary by library and kernel version.

#### Bounding Blocking in Schedulability Analysis

For fixed-priority periodic task $i$ with computation time $C_i$, period $T_i$, blocking term $B_i$, and higher-priority set $hp(i)$, the worst-case response time is the smallest fixed point of:

$$R_i = C_i + B_i + \sum_{j \in hp(i)} \left\lceil \frac{R_i}{T_j} \right\rceil C_j$$

The task meets its deadline if $R_i \le D_i$. Under a ceiling protocol (or single-level inheritance without nesting), $B_i$ is the length of the longest critical section of a lower-priority task on a lock whose ceiling is at least the priority of task $i$. Nested locks and chained blocking increase $B_i$ under inheritance.

**Example**

Three tasks with implicit deadlines (milliseconds): $\tau_1$ ($T=10$, $C=2$), $\tau_2$ ($T=20$, $C=5$), $\tau_3$ ($T=50$, $C=10$). $\tau_3$ holds a lock for up to 3 ms in a critical section, and $\tau_1$ uses the same lock. Then $B_1 = 3$, and $B_2 = 3$ as well (because $\tau_3$, running at $\tau_1$'s priority while in the critical section, can delay $\tau_2$). $B_3 = 0$.

```python
from math import ceil

tasks = [  # name, period (= deadline), C, blocking B, in priority order
    ("tau1", 10, 2, 3),
    ("tau2", 20, 5, 3),
    ("tau3", 50, 10, 0),
]

def response_times(tasks):
    out = []
    for i, (name, T, C, B) in enumerate(tasks):
        r = C + B
        while True:
            nxt = C + B + sum(ceil(r / Tj) * Cj for (_, Tj, Cj, _) in tasks[:i])
            if nxt == r:
                break
            if nxt > T:
                r = None
                break
            r = nxt
        out.append((name, T, C, B, r))
    return out

print(f"{'task':<6}{'T':>4}{'C':>4}{'B':>4}{'R':>5}  ok")
for name, T, C, B, r in response_times(tasks):
    print(f"{name:<6}{T:>4}{C:>4}{B:>4}{('-' if r is None else r):>5}  {'yes' if r is not None else 'NO'}")
```

**Output**

```text
task     T   C   B    R  ok
tau1    10   2   3    5  yes
tau2    20   5   3   10  yes
tau3    50  10   0   19  yes
```

Without a protocol, the medium-priority interference on $L$ is unbounded in the model, so no finite $B_1$ exists.

#### Deadlock

A deadlock needs four conditions (Coffman): mutual exclusion, hold-and-wait, no preemption, and circular wait. Removing any one prevents it.

| Strategy | How |
| --- | --- |
| Global lock ordering | Always acquire locks in one agreed order (for example by level number or address) |
| Atomic multi-lock acquisition | `std::scoped_lock` / `std::lock` use a deadlock-avoidance algorithm |
| Try-lock with back-off | `try_lock`, release everything on failure, retry after a delay (risk of livelock without randomization) |
| Timeouts | Timed acquire and a defined fault reaction |
| No locks across boundaries | Never call callbacks, virtual functions, or I/O while holding a lock |
| Lock-free or message-passing design | Remove the locks |
| Ceiling protocols | Prevent deadlock among ceiling-protected locks when ceilings are assigned correctly |

**Example**

```cpp
#include <mutex>

std::mutex arm_mtx, gripper_mtx;

void task_a()                                   // arm then gripper
{
    std::lock_guard a(arm_mtx);
    std::lock_guard g(gripper_mtx);
    /* coordinated motion */
}

void task_b_buggy()                             // gripper then arm: opposite order, can deadlock with task_a
{
    std::lock_guard g(gripper_mtx);
    std::lock_guard a(arm_mtx);
}

void task_b_fixed()
{
    std::scoped_lock both(arm_mtx, gripper_mtx);   // order-independent, deadlock-free acquisition
    /* coordinated motion */
}
```

#### Livelock, Starvation, and Lock Convoys

- **Livelock**: activities keep reacting to each other (for example repeated try-lock back-off in lockstep) without progress. Add randomized back-off or a deterministic tie-breaker such as thread ID.
- **Starvation**: an activity waits indefinitely because others keep winning. Causes include unfair locks, reader-preferring reader-writer locks, and `SCHED_FIFO` threads that never yield. Use FIFO-fair primitives (ticket locks, queue locks) where fairness matters.
- **Lock convoy**: threads repeatedly wake and block on a hot lock, degrading throughput through context switches. Reduce hold times, split the lock, or restructure ownership.

#### Rules for Synchronization in Real-Time Code

1. Do not share a plain (non-inheriting) mutex between real-time and non-real-time threads.
2. Do not allocate memory, log, or perform blocking I/O while holding any lock that a real-time thread can take.
3. Keep critical sections short with a documented worst-case length. Include it in the blocking term of the schedulability analysis.
4. Prefer wait-free hand-offs (triple buffer, SPSC ring, atomics) between real-time and non-real-time activities. The real-time side must never wait for the non-real-time side.
5. Give the real-time side a bounded fallback: `try_lock`, or the last good value, plus a counter for missed updates and a defined reaction when data is stale.
6. Avoid `std::recursive_mutex`, reader-writer locks, and condition variables in hard real-time paths unless their timing is documented.
7. Lock memory (`mlockall`) and pre-fault stacks so a lock operation never triggers a page fault.
8. Use signals (`sem_post`, `eventfd`, futex wake) to wake non-real-time threads, never to make the real-time thread wait.

### Embedded and RTOS Synchronization

#### Interrupt Handlers and Tasks

Interrupt handlers cannot block, so they cannot take a mutex that a task might hold. The standard pattern is *deferred processing*: the handler does the minimum (capture a timestamp, clear the interrupt source, read a hardware register) and signals a task through an ISR-safe primitive, and the task does the real work.

| Mechanism | Used for | Notes |
| --- | --- | --- |
| Disable interrupts (critical section) | Short exclusion between a task and an ISR on a single core | Adds latency to all interrupts. Keep to a few instructions. |
| Interrupt-priority masking (Cortex-M `BASEPRI`) | Mask only interrupts at or below a threshold | Lets critical high-priority interrupts run |
| Binary semaphore / task notification / event flags from ISR | Wake a task | Use the ISR-specific API |
| Queue from ISR | Pass data | Use the ISR-specific API, fixed-size items |
| Lock-free SPSC buffer | ISR produces, task consumes | No masking needed, ISR must be the only writer |
| Atomic operations | Flags and counters | Requires exclusive-access instructions or library support |

**Example**: FreeRTOS deferred interrupt processing and a shared-bus mutex

```c
#include "FreeRTOS.h"
#include "semphr.h"
#include "task.h"

static SemaphoreHandle_t enc_sem;      /* binary semaphore: ISR to task signal */
static SemaphoreHandle_t spi_mutex;    /* mutex: shared SPI bus, has priority inheritance */
static volatile uint32_t enc_stamp;    /* written by ISR, read by task after the take */

void EXTI0_IRQHandler(void)            /* encoder index pulse */
{
    BaseType_t woken = pdFALSE;
    enc_stamp = capture_timer_value(); /* minimal work in the ISR */
    clear_exti_flag();
    xSemaphoreGiveFromISR(enc_sem, &woken);
    portYIELD_FROM_ISR(woken);         /* switch immediately if a higher-priority task became ready */
}

static void encoder_task(void *arg)
{
    (void)arg;
    for (;;) {
        if (xSemaphoreTake(enc_sem, pdMS_TO_TICKS(10)) == pdTRUE) {
            process_index_pulse(enc_stamp);
        } else {
            report_encoder_timeout();  /* bounded wait and a defined reaction */
        }
    }
}

static int read_sensor_over_spi(uint8_t reg, uint16_t *out)
{
    if (xSemaphoreTake(spi_mutex, pdMS_TO_TICKS(2)) != pdTRUE)
        return -1;                     /* never wait forever on a shared bus */
    int rc = spi_transfer(reg, out);
    xSemaphoreGive(spi_mutex);
    return rc;
}

void init_sync(void)
{
    enc_sem   = xSemaphoreCreateBinary();
    spi_mutex = xSemaphoreCreateMutex();   /* mutex type: priority inheritance, not usable from ISRs */
}
```

FreeRTOS mutexes implement priority inheritance, while binary semaphores do not. FreeRTOS direct-to-task notifications (`vTaskNotifyGiveFromISR`, `ulTaskNotifyTake`) are a lighter alternative to a binary semaphore for one-to-one signaling. `taskENTER_CRITICAL()` masks interrupts up to the configured maximum system-call priority on Cortex-M and must stay very short.

**Zephyr equivalents**

| Need | Zephyr API |
| --- | --- |
| Mutual exclusion between threads, with priority inheritance | `k_mutex_lock(&m, K_MSEC(2))`, `k_mutex_unlock` |
| Signal from ISR to thread | `k_sem_give` (ISR-safe), `k_sem_take` |
| Short exclusion including ISRs and SMP | `k_spin_lock`, `k_spin_unlock` |
| Condition wait | `k_condvar_wait`, `k_condvar_signal` |
| Wait on several objects | `k_poll` |
| Message passing | `k_msgq_put`, `k_msgq_get`, `k_pipe`, `k_fifo` |

Check your RTOS documentation for which calls are allowed in interrupt context, and which objects support priority inheritance.

**Key Points**

- A mutex must never be used from an ISR, because the ISR has no task identity to own it and cannot block.
- Shared variables between an ISR and a task need either atomic access or a critical section. A `volatile` variable wider than the native word size can still tear.
- Multicore microcontrollers and asymmetric systems may not support atomic operations across cores with different bus paths. Use the hardware semaphore or mailbox unit documented in the SoC reference manual. [Device-dependent, verify.]
- When a shared memory region is between cores without cache coherence, each hand-off also needs cache maintenance and barriers. A lock alone is not enough.

### Operating-System and Inter-Process Primitives

Processes have separate address spaces, so synchronization objects must live in shared memory or be provided by the kernel. Each of these entries is a refresher of the facility in question.

| Primitive | Scope | Notes |
| --- | --- | --- |
| Process-shared `pthread_mutex_t` / `pthread_cond_t` | Processes that map the same shared memory | Requires `PTHREAD_PROCESS_SHARED`, and robust mutexes handle a crashed owner (`EOWNERDEAD`, then `pthread_mutex_consistent`) |
| Named POSIX semaphore (`sem_open`) | Any process with the name | Persists until `sem_unlink`. Leaked semaphores survive process crashes. |
| Unnamed POSIX semaphore in shared memory (`sem_init` with `pshared=1`) | Processes that map the memory | No name to clean up |
| System V semaphores (`semget`) | Any process with the key | `SEM_UNDO` can release on process exit, older API |
| `eventfd`, pipes, UNIX sockets | Kernel objects, usable with `poll`/`epoll` | Good for waking event loops |
| File locks (`flock`, `fcntl` record locks, `F_OFD_SETLK`) | Advisory, between processes using the same file | Good for single-instance guards and resource ownership files |
| Futex on shared memory | Processes | Building block beneath the pthread primitives |

**Key Points**

- A process-shared mutex in a region that a less trusted process can write is a shared failure point: that process can corrupt it or hold it indefinitely. For one-way channels between trust domains, lock-free protocols with a read-only consumer mapping are safer.
- When a process dies, kernel-managed objects (file locks, SysV `SEM_UNDO`) are released automatically, while POSIX semaphores and non-robust mutexes are not. Plan recovery accordingly.
- Use timeouts on every cross-process wait, and let a supervisor detect and handle the failure instead of blocking forever.

### Synchronization in ROS 2

In ROS 2, callbacks (timers, subscriptions, services) are run by an *executor*, and *callback groups* control which callbacks may run concurrently. A *mutually exclusive* group never runs two of its callbacks at once, and a *reentrant* group allows concurrent execution. With a single-threaded executor, callbacks never overlap, so callback-to-callback races cannot occur (but other threads, such as driver threads, may still race with them).

| Situation | Synchronization need |
| --- | --- |
| Single-threaded executor, state touched only by callbacks | None |
| Multi-threaded executor, callbacks in the same mutually exclusive group | None between those callbacks |
| Multi-threaded executor, callbacks in different groups or reentrant group | Mutex, atomics, or lock-free hand-off |
| Callback and a separate worker thread | Mutex, queue, or lock-free structure |
| Real-time loop reading data produced by a callback | Wait-free latest-value hand-off (triple buffer, seqlock) |

**Example**: short critical sections and no publishing under a lock

```cpp
#include <mutex>
#include <rclcpp/rclcpp.hpp>
#include <sensor_msgs/msg/imu.hpp>
#include <std_msgs/msg/float64.hpp>

struct ImuSample { double wz{0.0}; double stamp{0.0}; };

class Fusion : public rclcpp::Node {
public:
    Fusion() : Node("fusion")
    {
        cg_a_ = create_callback_group(rclcpp::CallbackGroupType::MutuallyExclusive);
        cg_b_ = create_callback_group(rclcpp::CallbackGroupType::MutuallyExclusive);   // different group: may run concurrently

        rclcpp::SubscriptionOptions so;
        so.callback_group = cg_a_;
        sub_ = create_subscription<sensor_msgs::msg::Imu>(
            "imu", rclcpp::SensorDataQoS(),
            [this](sensor_msgs::msg::Imu::ConstSharedPtr m) { on_imu(*m); }, so);

        pub_   = create_publisher<std_msgs::msg::Float64>("yaw_rate", 10);
        timer_ = create_wall_timer(std::chrono::milliseconds(10), [this] { on_timer(); }, cg_b_);
    }

private:
    void on_imu(const sensor_msgs::msg::Imu& m)
    {
        ImuSample s{m.angular_velocity.z, rclcpp::Time(m.header.stamp).seconds()};   // convert outside the lock
        std::lock_guard<std::mutex> lk(mtx_);
        imu_ = s;                                                                    // short critical section
    }

    void on_timer()
    {
        ImuSample s;
        { std::lock_guard<std::mutex> lk(mtx_); s = imu_; }       // copy out under the lock
        std_msgs::msg::Float64 out;
        out.data = s.wz;                                          // heavy work on the copy
        pub_->publish(out);                                       // never publish while holding the lock
    }

    std::mutex mtx_;
    ImuSample imu_;
    rclcpp::CallbackGroup::SharedPtr cg_a_, cg_b_;
    rclcpp::Subscription<sensor_msgs::msg::Imu>::SharedPtr sub_;
    rclcpp::Publisher<std_msgs::msg::Float64>::SharedPtr pub_;
    rclcpp::TimerBase::SharedPtr timer_;
};
```

**Key Points**

- `publish` can enter the middleware, allocate, or block depending on QoS and implementation. Holding an application lock across it couples unrelated callbacks and can deadlock if a subscriber in the same process tries to take the same lock through intra-process delivery.
- ROS 2 wait sets and guard conditions (`rclcpp::WaitSet`, `rclcpp::GuardCondition`) let custom executors or threads wait for topics, timers, and application-triggered events. They are the ROS 2 equivalent of a condition variable or event.
- For a hard real-time loop, ROS 2 callbacks and executor queues add jitter. A common architecture keeps the control loop in its own thread or process and exchanges state with ROS 2 nodes through a wait-free channel.

### Distributed Synchronization

Across machines there is no shared memory and no common clock, so local primitives do not apply. Robots sharing resources (an elevator, a charging dock, a narrow corridor, a workcell tool changer) need *distributed mutual exclusion*.

| Approach | Characteristics |
| --- | --- |
| Central arbiter (fleet manager) | Simple and predictable, but a single point of failure unless replicated |
| Lease-based lock | A holder gets the lock for a bounded time and must renew it, so a crashed holder's lock expires |
| Consensus-backed lock service (etcd, ZooKeeper, Consul, Raft-based stores) | Linearizable lock and lease semantics, suited to correctness-critical exclusion |
| Single-node key-value lock (for example a Redis `SET NX PX` key) | Adequate for efficiency-oriented locking, where an occasional double grant is tolerable. Correctness-critical use requires more care, and its guarantees depend on deployment. |
| Token passing, mutual-exclusion algorithms (Ricart-Agrawala, Raymond) | Academic staples, rarely used directly in fleet software |

**Leases alone are not safe.** A holder can be paused (garbage collection, scheduling delay, network partition) for longer than its lease, then resume and act as though it still holds the lock while another node has been granted it. The standard defense is a *fencing token*: the lock service issues a monotonically increasing number with each grant, and the protected resource rejects any request carrying a token lower than the highest it has seen.

**Example**

```python
class StaleToken(Exception):
    pass

class ElevatorController:
    """The resource being protected enforces fencing."""

    def __init__(self):
        self.highest_token = -1

    def move(self, token, floor):
        if token < self.highest_token:
            raise StaleToken(f"token {token} is older than {self.highest_token}")
        self.highest_token = token
        self._drive_to(floor)

    def _drive_to(self, floor):
        print(f"elevator -> floor {floor}")

elevator = ElevatorController()
elevator.move(token=41, floor=3)        # robot A holds the lease with token 41
elevator.move(token=42, floor=5)        # robot B acquired the lock after A's lease expired
try:
    elevator.move(token=41, floor=1)    # robot A wakes from a long pause and acts on its old lease
except StaleToken as e:
    print("rejected:", e)
```

**Output**

```text
elevator -> floor 3
elevator -> floor 5
rejected: token 41 is older than 42
```

**Key Points**

- Clock skew and variable network delay mean that lease durations must include safety margins, and lease expiry must never be the only guard for safety-critical exclusion.
- A robot that loses contact with the lock service should assume it has lost the lock and move to a safe state after a defined time. Physical safety interlocks (safety PLC, light curtains, zone scanners) remain the authority for human safety. Software locks coordinate throughput and avoid collisions, and do not replace them.
- Distributed coordination is a topic of its own (consensus, clocks, failure detection). Treat this section as the local-to-distributed bridge.

### Language-Level Support

| Language | Mutual exclusion | Signaling | Notes |
| --- | --- | --- | --- |
| C++ | `std::mutex`, `std::shared_mutex`, `std::scoped_lock` | `std::condition_variable`, `std::counting_semaphore`, `std::latch`, `std::barrier`, `atomic::wait` | Data races are undefined behavior. Clang thread-safety annotations add static checking. |
| C | `pthread_mutex_t`, C11 `mtx_t`, `_Atomic` | `pthread_cond_t`, `sem_t`, `cnd_t` | POSIX offers the richest attribute control (PI, robust, process-shared) |
| Rust | `Mutex<T>`, `RwLock<T>` (the lock owns the data), `parking_lot` | `Condvar`, `mpsc` channels, `std::sync::atomic` | Safe code cannot have data races (`Send`/`Sync`), but deadlock and priority inversion remain possible. A panic while holding a std `Mutex` poisons it. |
| Python | `threading.Lock`, `RLock` | `Condition`, `Semaphore`, `Event`, `Barrier`, `queue.Queue` | The global interpreter lock (GIL) serializes bytecode in standard builds but does not make compound operations such as `x += 1` atomic. `asyncio` primitives are not thread-safe. |
| Java / Kotlin | `synchronized`, `ReentrantLock`, `StampedLock` | `wait`/`notify`, `Condition`, `CountDownLatch`, `Semaphore`, `BlockingQueue` | Garbage collection pauses affect real-time behavior regardless of locking |
| Go | `sync.Mutex`, `sync.RWMutex`, `sync/atomic` | Channels, `sync.WaitGroup`, `sync.Cond` | Channels encourage ownership transfer instead of shared state |
| IEC 61131-3 PLC | Usually none: cyclic tasks exchange data through a process image | Task interlocks | Vendor runtimes define consistency of shared variables, so check the documentation for multi-task access |

**Example**: compile-time lock checking with Clang thread-safety annotations

```cpp
#include <mutex>

#define CAPABILITY(x)        __attribute__((capability(x)))
#define SCOPED_CAPABILITY    __attribute__((scoped_lockable))
#define GUARDED_BY(x)        __attribute__((guarded_by(x)))
#define ACQUIRE(...)         __attribute__((acquire_capability(__VA_ARGS__)))
#define RELEASE(...)         __attribute__((release_capability(__VA_ARGS__)))
#define REQUIRES(...)        __attribute__((requires_capability(__VA_ARGS__)))

class CAPABILITY("mutex") Mutex {
public:
    void lock()   ACQUIRE() { m_.lock(); }
    void unlock() RELEASE() { m_.unlock(); }
private:
    std::mutex m_;
};

class SCOPED_CAPABILITY Guard {
public:
    explicit Guard(Mutex& m) ACQUIRE(m) : m_(m) { m_.lock(); }
    ~Guard() RELEASE() { m_.unlock(); }
private:
    Mutex& m_;
};

class JointLimits {
public:
    void set_max_speed(double v) { Guard g(mu_); max_speed_ = v; }     // OK
    double unsafe_read() { return max_speed_; }                        // warning: reading without holding mu_
private:
    Mutex mu_;
    double max_speed_ GUARDED_BY(mu_) = 0.0;
};
// Build with: clang++ -std=c++17 -Wthread-safety -c limits.cpp
```

### Performance Considerations

The fraction $s$ of execution time spent in critical sections limits parallel speedup on $n$ cores (Amdahl's law applied to lock-protected work):

$$S(n) = \frac{1}{s + \frac{1-s}{n}}$$

**Example**: with $s = 0.1$ and $n = 8$, $S = 1/(0.1 + 0.1125) \approx 4.7$. The asymptotic limit is $1/s = 10$, regardless of core count.

The utilization of a single lock used by $N$ threads, each acquiring it at rate $f$ with mean hold time $h$, is:

$$\rho = N \cdot f \cdot h$$

**Example**: 4 threads at 1 kHz with a 20 µs hold time give $\rho = 4 \cdot 1000 \cdot 20\times10^{-6} = 0.08$. As $\rho$ approaches 1, queueing delay grows sharply, and a lock in that regime needs redesign (shorter sections, sharding, or removal).

| Technique | Effect |
| --- | --- |
| Shorten critical sections | Reduces both contention and blocking time |
| Shard the lock (per-joint, per-sensor locks) | Reduces contention, raises deadlock risk if multiple shards are needed together |
| Give each thread its own data and merge later | Removes sharing |
| Avoid false sharing with `alignas(64)` or the platform's line size | Stops unrelated variables from bouncing the same cache line |
| Batch updates | Fewer lock acquisitions |
| Pin threads and isolate cores | Reduces lock-holder preemption and migration |
| Avoid lock-free structures unless a problem is measured | Their complexity carries its own risk |

An uncontended mutex operation typically costs tens of nanoseconds, while a contended one adds a system call and context switch (microseconds or more). Exact numbers depend heavily on hardware, kernel, and load [Unverified], so measure on the target.

### Verification and Diagnostics

| Goal | Tool or technique |
| --- | --- |
| Detect data races at runtime (in-process) | ThreadSanitizer (`-fsanitize=thread`), Valgrind Helgrind/DRD |
| Detect lock-order inversion | ThreadSanitizer, Helgrind, Linux kernel lockdep (`CONFIG_PROVE_LOCKING`) |
| Static lock discipline | Clang `-Wthread-safety`, Rust's type system |
| Inspect blocked threads | `gdb -p PID` then `thread apply all bt`, `eu-stack`, `/proc/PID/task/TID/stack` (privileged) |
| Trace futex contention | `strace -f -e trace=futex` (intrusive), `perf trace`, `perf lock record` and `perf lock report` |
| Scheduling and priority boosts | ftrace/`trace-cmd` with `sched_switch`, `sched_wakeup`, and `sched_pi_setprio` events |
| Kernel lock statistics | `CONFIG_LOCK_STAT` and `/proc/lock_stat` |
| Model check protocols | TLA+, SPIN, Loom (Rust), GenMC, CDSChecker |
| Stress and fault injection | Randomized sleeps at synchronization points, CPU and memory aggressors, kill -9 on peers, thermal and load extremes |

ThreadSanitizer analyzes one process. It cannot see accesses made by other processes to shared memory, nor hardware effects, so cross-process and ISR-level protocols need model checking, stress tests, and fault injection. Sanitizers change timing, so a clean sanitizer run complements but does not replace timing measurements on the production build.

### Choosing a Primitive

```mermaid
flowchart TD
    A[Need to coordinate activities] --> B{Mutual exclusion or signaling?}
    B -- Signaling --> C{Who signals?}
    C -- ISR or signal handler --> D[Binary semaphore, task notification, eventfd, sem_post]
    C -- Thread --> E{Wait on a data predicate?}
    E -- Yes --> F[Condition variable with mutex and predicate]
    E -- No --> G[Semaphore, event, latch, or atomic wait]
    B -- Mutual exclusion --> H{Real-time thread involved?}
    H -- No --> I[std mutex with RAII, reader-writer lock only if measured]
    H -- Yes --> J{Can data be handed off without a lock?}
    J -- Latest value --> K[Triple buffer or seqlock with bounded retries]
    J -- Stream of messages --> L[SPSC ring buffer with drop policy]
    J -- No, must share --> M[Priority-inheriting or ceiling mutex, bounded short critical section]
    M --> N[Include blocking time in schedulability analysis]
```

| Need | Preferred primitive | Avoid |
| --- | --- | --- |
| Protect a small structure among non-real-time threads | `std::mutex` with `lock_guard` | Recursive mutex |
| Real-time reader of the latest state from a non-real-time writer | Triple buffer, seqlock | Shared mutex without PI, `std::atomic` of a large struct |
| Real-time producer of events to a logger | SPSC ring with drop counter, then `sem_post` or `eventfd` to wake the logger | Blocking queue the real-time thread can wait on |
| Wait for a condition involving shared state | Condition variable with predicate | Polling with `sleep` |
| ISR to task notification | `FromISR` semaphore or task notification | Mutex in ISR, long work in ISR |
| Limit concurrent access to N instances | Counting semaphore | Ad hoc counters without locks |
| One-time initialization | `std::call_once`, function-local static | Hand-written double-checked locking |
| Exclusive use of a physical resource across robots | Consensus-backed lease with fencing token, plus physical interlocks | Wall-clock-only lease |

### Common Pitfalls

- Reading or writing multi-word shared data without synchronization and getting torn values that are correct "most of the time".
- Using `volatile` instead of atomics or locks.
- Checking a condition outside the mutex and then waiting, which loses wake-ups. Waiting without a predicate loop.
- Holding a lock while calling a callback, publishing a message, logging, or doing I/O.
- Acquiring multiple locks in inconsistent order.
- Using a default mutex between real-time and non-real-time threads and suffering unbounded priority inversion.
- Using a binary semaphore as a mutex and losing priority inheritance and ownership checking.
- Calling non-async-signal-safe functions (mutex lock, `printf`, `malloc`) in a signal handler, or using a mutex in an ISR.
- Forgetting that `std::atomic<LargeStruct>` may be implemented with a lock.
- Spinning in user space on a lock whose holder may be preempted.
- Seqlock readers that spin forever because the writer was preempted mid-write.
- Choosing weaker memory orders than needed, then seeing failures only on Arm or only under load.
- Ignoring the ABA problem in hand-rolled lock-free stacks and free lists.
- Sharing a process-shared mutex with a less trusted process, or not using robust mutexes.
- Trusting an expired-lease model without fencing in distributed coordination.
- Relying on a sanitizer-clean run to prove timing behavior.
- Testing only on an idle system, on x86 only, or with a single core.

### Design Checklist

1. List all shared mutable state and identify its owner. Prefer ownership by a single thread with message passing over shared locks.
2. For each piece of shared state, choose the lightest mechanism that is correct: no sharing, wait-free hand-off, atomic, mutex.
3. Keep real-time threads free of locks shared with non-real-time code. Where a lock is unavoidable, use priority inheritance or a ceiling protocol and bound the critical section.
4. Define a global lock order and document it. Use `std::scoped_lock` or equivalent for multi-lock acquisition.
5. Use RAII for every lock and apply predicate-based condition waits.
6. Use timeouts and defined fault reactions on all waits outside hard-real-time-safe paths, and include the blocking term in schedulability analysis.
7. Use ISR-safe primitives in interrupt handlers, do minimal work there, and defer the rest to a task.
8. For inter-process and inter-core sharing, define versioned layouts, use robust or lock-free protocols, and handle peer death.
9. Add freshness checks (sequence numbers, timestamps) wherever data is handed across lock-free channels.
10. Annotate locks (`GUARDED_BY`), run ThreadSanitizer and lockdep in CI, and stress-test with randomized delays and fault injection.
11. Verify timing on the target with production kernel, scheduler, and isolation settings, and re-verify after any change to locking code.
12. For distributed resources, use consensus-backed leases with fencing tokens and keep independent physical safety interlocks.

**Conclusion**

Synchronization primitives form a layered toolkit: hardware atomics and barriers at the bottom, locks and signaling objects built on them, and higher-level patterns such as queues, triple buffers, and leases on top. General-purpose software mostly needs correctness, which mutexes and condition variables provide when used with discipline. Robotics and automation add a second requirement, bounded timing, which demands priority-inversion control, short and analyzable critical sections, wait-free hand-offs at real-time boundaries, and ISR-safe signaling in embedded code. The most robust designs minimize shared mutable state, give every shared object a clear owner and protocol, verify lock discipline statically and dynamically, and treat timing evidence from the real target as part of the correctness argument.

**Related Topics**

- C++ memory model and atomics in depth
- Lock-free and wait-free data structures (SPSC/MPMC queues, hazard pointers, epoch reclamation)
- Real-time scheduling policies and schedulability analysis (`SCHED_FIFO`, `SCHED_DEADLINE`, response-time analysis)
- Priority inheritance and ceiling protocols (PIP, PCP, SRP)
- PREEMPT_RT internals: rt_mutex, threaded interrupts, and kernel locking
- Futex internals and user-space synchronization libraries
- ROS 2 executors, callback groups, and real-time middleware
- Actor model, message passing, and communicating sequential processes
- Transactional memory and read-copy-update
- Distributed consensus (Raft, Paxos), leases, and fencing tokens
- Time synchronization and clocks in distributed systems
- Concurrency testing: sanitizers, model checking, and fault injection
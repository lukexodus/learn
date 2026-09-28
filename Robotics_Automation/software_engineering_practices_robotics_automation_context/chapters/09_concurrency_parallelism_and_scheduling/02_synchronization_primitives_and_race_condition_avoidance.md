## Synchronization Primitives and Race Condition Avoidance


### Overview

This item builds directly on the race condition and synchronization primitive concepts introduced under multithreading and thread safety, expanding from the survey-level treatment there into the practical mechanics, correctness properties, and selection criteria for each primitive, along with concrete avoidance strategies for the race conditions they exist to prevent. A race condition, as previously defined, occurs when correctness depends on the relative timing or interleaving of concurrent threads' access to shared state — everything in this item is oriented toward eliminating that dependency by construction.

### Taxonomy of Synchronization Primitives

```mermaid
flowchart TD
    A[Synchronization Primitives] --> B[Blocking]
    A --> C[Non-blocking / Lock-free]
    B --> B1[Mutex]
    B --> B2[Semaphore]
    B --> B3[Condition Variable]
    B --> B4[Read-Write Lock]
    B --> B5[Barrier]
    C --> C1[Atomic Operations]
    C --> C2[Compare-and-Swap-based structures]
```

### Mutex: Mechanics and Correct Usage

A mutex (mutual exclusion lock) permits exactly one thread to hold it at a time; any other thread attempting to acquire it blocks until the holder releases it.

**Key Points**

- **Ownership semantics**: unlike a semaphore, a mutex is owned by the specific thread that locked it, and typically only that thread may unlock it — this ownership property is what enables priority inheritance (introduced under real-time operating system concepts), since the kernel/runtime can identify exactly which thread to temporarily boost
- **Critical section discipline**: the region of code between lock and unlock should be as short as possible, containing only the operations that genuinely require exclusive access — holding a mutex across a blocking call (I/O, another lock acquisition, a long computation) needlessly extends contention and, in the worst case, contributes directly to priority inversion duration or deadlock risk
- **Recursive vs. non-recursive mutexes**: a recursive mutex allows the same thread to lock it multiple times without deadlocking itself (tracking a lock count, released only after a matching number of unlocks), whereas a non-recursive mutex deadlocks a thread that attempts to lock it twice — recursive mutexes are convenient for code with re-entrant call paths but are frequently considered a design smell, since needing lock re-entrancy often indicates a critical section boundary that isn't cleanly scoped

```cpp
// RAII-based mutex usage — the correct default pattern in C++
std::mutex data_mutex;
int shared_counter = 0;

void increment_safely() {
    std::lock_guard<std::mutex> lock(data_mutex);  // acquired here
    shared_counter++;
}  // released automatically here, even if an exception was thrown
```

### Semaphore: Counting and Signaling

A semaphore maintains an internal count and provides two operations: **wait/acquire** (decrements the count, blocking if it would go negative) and **signal/post/release** (increments the count, potentially waking a blocked waiter).

**Key Points**

- **Binary semaphore**: count restricted to 0 or 1, commonly used for simple signal-and-wait handoff between two threads or between an ISR and a task (as shown under interrupt handling and hardware timers, where `xSemaphoreGiveFromISR` signals a waiting control-loop task)
- **Counting semaphore**: count can range over multiple values, appropriate for tracking availability of a pool of $N$ identical resources (e.g., $N$ available buffer slots) — a thread acquires the semaphore to claim a slot and releases it when done, with the count itself enforcing that no more than $N$ threads hold a slot simultaneously
- Unlike a mutex, a semaphore has no ownership concept — any thread may signal it, including one that never called wait on it, which makes semaphores suitable for ISR-to-task signaling (an ISR cannot meaningfully "own" a mutex in the way a schedulable task can) but also means a semaphore provides no priority inheritance protection against priority inversion, since there is no single identifiable owner to boost

### Condition Variables: Waiting for a Predicate

A condition variable allows a thread to block until notified that some associated condition may have become true, always used in conjunction with a mutex protecting that condition's underlying state.

```cpp
#include <mutex>
#include <condition_variable>
#include <queue>

std::mutex queue_mutex;
std::condition_variable queue_cv;
std::queue<int> work_queue;

void producer(int item) {
    {
        std::lock_guard<std::mutex> lock(queue_mutex);
        work_queue.push(item);
    }
    queue_cv.notify_one();
}

void consumer() {
    std::unique_lock<std::mutex> lock(queue_mutex);
    queue_cv.wait(lock, [] { return !work_queue.empty(); });  // predicate checked under lock
    int item = work_queue.front();
    work_queue.pop();
}
```

**Key Points**

- **The predicate check is mandatory, not optional**: `wait` must be called with (or manually wrapped around) a predicate check in a loop, because of **spurious wakeups** — a condition variable may wake a waiting thread even when no corresponding notify occurred, and the C++/POSIX standards explicitly permit this, so code that assumes "woken means the condition is true" without re-checking is incorrect
- **Lost wakeup avoidance**: the notify call must occur while (or in a way that ensures) the corresponding state change is visible under the same mutex the waiter checks — notifying without holding the mutex, or notifying before the state change is actually committed, risks the classic lost-wakeup bug where a waiter that hasn't started waiting yet misses a signal that already fired
- `notify_one` wakes at most one waiting thread; `notify_all` wakes every waiter, who then each re-check the predicate and re-block if it's no longer satisfied for them specifically — using `notify_all` when only one waiter can actually proceed is a common but relatively harmless inefficiency (a "thundering herd" of wasted wakeups), whereas using `notify_one` when multiple distinct waiters actually need to wake is a genuine bug

### Read-Write Locks

**Key Points**

- Permits either multiple concurrent readers or one exclusive writer, never both simultaneously — appropriate when a shared structure is read far more frequently than written, since a plain mutex would needlessly serialize readers that have no actual conflict with each other
- **Writer starvation**: a naive read-write lock implementation that always prioritizes waiting readers over a waiting writer can starve writers indefinitely under continuous read load — production-quality read-write lock implementations typically include a fairness mechanism (e.g., a writer that has been waiting blocks new readers from jumping the queue) specifically to bound this
- The overhead of a read-write lock's more complex internal bookkeeping exceeds a plain mutex's overhead per individual acquisition — the net benefit depends on actual read/write ratio and contention level, and for infrequently-accessed or write-heavy shared state, a plain mutex may outperform a read-write lock despite the latter's more sophisticated design [Inference]

### Barriers

**Key Points**

- A barrier blocks all participating threads until every one of them has reached the barrier point, then releases all of them simultaneously — used to synchronize phases of a parallel computation where no thread should proceed to the next phase until all threads have finished the current one
- Common in parallel numerical/perception pipelines (e.g., a point-cloud processing stage split across multiple worker threads, all of which must finish before a subsequent stage begins reading their combined output) rather than in typical event-driven robotics control-loop code, where the producer/consumer and signal/wait patterns above are more common

### Atomic Operations and Lock-Free Techniques

**Key Points**

- Hardware-supported atomic instructions (load, store, fetch-and-add, compare-and-swap) execute as a single indivisible step without requiring a full lock acquisition, avoiding both the overhead of kernel/runtime lock arbitration and the possibility of priority inversion or deadlock inherent to blocking primitives
- **Compare-and-swap (CAS)** is the foundational primitive for most lock-free data structures: it atomically checks whether a memory location still holds an expected value and, only if so, replaces it with a new value, reporting success or failure — lock-free algorithms typically use CAS in a retry loop (read current value, compute new value, CAS; if CAS fails because another thread modified it first, retry from the read)
- **Memory ordering**: atomic operations carry an associated memory ordering (e.g., C++'s `memory_order_relaxed`, `acquire`, `release`, `seq_cst`) governing what reordering the compiler and CPU are permitted to perform around the atomic operation — using an overly relaxed ordering incorrectly can reintroduce subtle races even though the atomic operation itself is individually indivisible, since surrounding non-atomic operations may still be reordered relative to it in ways the code did not anticipate
- Composing multiple atomic operations does not produce an atomic compound operation — checking one atomic flag and then updating a second atomic variable based on that check is not itself atomic as a whole, even though each individual step is; this composition gap is a common source of subtly reintroduced races in code that otherwise appears to "use atomics everywhere"

### Race Condition Avoidance Strategies (Beyond Just Locking)

```mermaid
flowchart TD
    A[Race Avoidance Strategies] --> B[Eliminate shared mutable state]
    A --> C[Confine mutation to a single thread]
    A --> D[Immutable / copy-on-write data]
    A --> E[Correctly-scoped locking]
    B --> B1[Message passing instead of shared memory]
    C --> C1[Single-writer, multiple-reader pattern]
    D --> D1[Return copies rather than references, under lock]
```

**Key Points**

- **The strongest avoidance strategy is eliminating shared mutable state entirely** — as introduced under multithreading and thread safety, message-passing designs (passing immutable copies of data between threads/callbacks) sidestep race conditions by construction rather than requiring correct, exhaustive locking discipline to prevent them after the fact
- **Single-writer, multiple-reader confinement**: when shared state cannot be eliminated, restricting write access to exactly one designated thread substantially narrows the surface area for races, since only that one thread's timing relative to readers needs reasoning about, rather than arbitrary thread-pair interleavings
- **Minimizing lock scope precisely to the critical section**: a lock held for exactly the duration needed (and no longer) both reduces contention and reduces the chance of an unrelated blocking operation occurring while the lock is held, which is the single most common practical discipline separating well-behaved concurrent code from code that merely happens to work under light testing load

### Selecting a Primitive: Decision Guide

**Example**

| Scenario | Recommended Primitive | Rationale |
| --- | --- | --- |
| Protecting a shared struct/object from concurrent read+write | Mutex (`std::lock_guard`/`std::unique_lock`) | Simple exclusive access; ownership enables priority inheritance |
| ISR-to-task handoff | Binary semaphore (ISR-safe API variant) | No ownership concept needed; ISR context cannot "own" a mutex meaningfully |
| Bounding concurrent access to a pool of $N$ identical resources | Counting semaphore | Count directly models resource availability |
| Producer/consumer with a "wait until non-empty" pattern | Condition variable + mutex | Avoids busy-waiting; predicate re-checked correctly on wake |
| Read-heavy, write-rare shared structure under real contention | Read-write lock | Avoids needlessly serializing concurrent readers |
| Single counter or flag under high-frequency contention | Atomic operation | Avoids lock overhead entirely for a single, simple variable |
| Synchronizing completion of parallel work phases | Barrier | All-or-nothing phase gating, not signal/wait between a fixed pair |
| Anything involving more than one related piece of shared state, updated together | Mutex protecting the whole compound update, not multiple independent atomics | Composed atomics are not themselves atomic as a whole |

---

**Related Topics**

- Deadlock avoidance via consistent lock ordering (introduced under multithreading and thread safety)
- Priority inheritance and priority ceiling protocols and their specific interaction with mutex ownership
- Lock-free data structure design (queues, ring buffers) for high-frequency producer/consumer pipelines
- Memory model and reordering semantics underlying correct atomic operation usage in C++/Rust
- ThreadSanitizer and other dynamic race-detection tooling for validating synchronization correctness
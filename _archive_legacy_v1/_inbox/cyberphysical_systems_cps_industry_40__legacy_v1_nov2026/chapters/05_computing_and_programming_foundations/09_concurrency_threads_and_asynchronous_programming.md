## Concurrency, Threads, and Asynchronous Programming


### Overview

Cyber-Physical Systems (CPS) must do many things at once: sample sensors, run control loops, service network requests, log data, and respond to operators, all while meeting timing constraints. **Concurrency** is the structuring of a program as multiple tasks whose executions overlap in time. **Parallelism** is the simultaneous execution of tasks on multiple processing units. A program can be concurrent without being parallel (one core interleaving tasks), and parallel work is a way of exploiting concurrency.

Three broad models dominate practical software:

- **Threads and processes** rely on the operating system scheduler to preempt and interleave units of execution.
- **Asynchronous (event-driven) programming** uses a single thread (or a few) that switches between tasks cooperatively whenever a task waits on I/O.
- **Message passing** isolates state inside tasks and communicates through queues or channels.

**Key Points**

- Concurrency improves responsiveness and throughput, but introduces nondeterminism, races, deadlocks, and timing hazards that are hard to reproduce.
- I/O-bound workloads (sensors, sockets, databases) benefit from threads or async. CPU-bound workloads need multiple processes, native code, or multiple cores.
- Hard real-time control loops require deterministic scheduling. Python threads and `asyncio` do not provide that, while C on an RTOS or PREEMPT_RT Linux can.
- Behavior varies by language version, operating system, compiler, and hardware memory model. Examples use Python 3.10 or later and C11 with POSIX threads.

### Concurrency in the CPS Stack

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 320" width="760" height="320" font-family="sans-serif" font-size="13">
<text x="380" y="24" text-anchor="middle" font-size="16" font-weight="bold">Concurrency Models by CPS Tier (svg_diagram)</text>
<rect x="30" y="50" width="220" height="110" fill="#fff4e6" stroke="#e8590c" rx="6" />
<text x="140" y="76" text-anchor="middle" font-weight="bold">Field / Firmware</text>
<text x="140" y="102" text-anchor="middle">Interrupts (ISRs)</text>
<text x="140" y="122" text-anchor="middle">RTOS tasks, priorities</text>
<text x="140" y="142" text-anchor="middle">Hard deadlines</text>
<rect x="270" y="50" width="220" height="110" fill="#e6fcf5" stroke="#0ca678" rx="6" />
<text x="380" y="76" text-anchor="middle" font-weight="bold">Edge Gateway</text>
<text x="380" y="102" text-anchor="middle">Threads + async I/O</text>
<text x="380" y="122" text-anchor="middle">Queues between stages</text>
<text x="380" y="142" text-anchor="middle">Soft deadlines</text>
<rect x="510" y="50" width="220" height="110" fill="#e8f0fe" stroke="#3b5bdb" rx="6" />
<text x="620" y="76" text-anchor="middle" font-weight="bold">Cloud / Analytics</text>
<text x="620" y="102" text-anchor="middle">Worker pools, processes</text>
<text x="620" y="122" text-anchor="middle">Distributed message queues</text>
<text x="620" y="142" text-anchor="middle">Throughput and scale</text>
<line x1="250" y1="105" x2="270" y2="105" stroke="#333" stroke-width="2" />
<line x1="490" y1="105" x2="510" y2="105" stroke="#333" stroke-width="2" />
<rect x="30" y="200" width="700" height="80" fill="#f8f9fa" stroke="#495057" rx="6" />
<text x="380" y="232" text-anchor="middle" font-weight="bold">Core concerns</text>
<text x="380" y="257" text-anchor="middle">Data races | Deadlock | Priority inversion | Latency and jitter | Backpressure</text>
</svg>

### Fundamental Concepts

#### Processes, Threads, and Tasks

A **process** has its own virtual address space and resources. A **thread** is a schedulable flow of control inside a process that shares the process's memory with its sibling threads. Sharing makes communication cheap but makes unsynchronized access dangerous. A **coroutine** or **async task** is a lightweight unit multiplexed by a user-space event loop rather than the kernel scheduler.

| Unit | Memory | Switch cost | Isolation | Typical use |
| --- | --- | --- | --- | --- |
| Process | Separate | High | Strong | CPU-bound parallelism, fault isolation |
| Thread | Shared | Medium | None (shared heap) | Blocking I/O, parallel C code |
| Coroutine | Shared | Very low | None | Many concurrent I/O waits |
| ISR | Shared with main code | Hardware-driven | None | Time-critical hardware events |

#### Preemptive versus Cooperative Scheduling

In **preemptive** scheduling the OS can interrupt a running thread at almost any instruction. In **cooperative** scheduling a task runs until it voluntarily yields (`await` in async code). Cooperative code has fewer race conditions between yield points, but a single task that never yields blocks every other task.

#### Amdahl's Law

If a fraction $p$ of a program can be parallelized across $N$ workers, the maximum speedup is:

$$S(N) = \frac{1}{(1-p) + \dfrac{p}{N}}$$

As $N \to \infty$, speedup approaches $1/(1-p)$. With $p = 0.9$, the limit is 10, regardless of core count. Synchronization overhead reduces real-world speedup further.

#### Little's Law

For a stable system, the average number of items in the system $L$ equals the arrival rate $\lambda$ times the average time each item spends in the system $W$:

$$L = \lambda W$$

This sizes queues and worker pools. If sensor messages arrive at $\lambda = 500$ per second and each takes $W = 20$ ms to process, then $L = 500 \times 0.02 = 10$ messages are in flight on average, so at least 10 concurrent workers (or a faster handler) are needed to keep up.

### Hazards of Shared State

#### Data Races and Race Conditions

A **data race** occurs when two threads access the same memory location concurrently, at least one access is a write, and there is no synchronization. In C11 this is undefined behavior. A **race condition** is a broader logic error where the outcome depends on timing, even if individual accesses are synchronized.

The classic failure is a non-atomic read-modify-write:

```python
import threading

counter = 0

def work():
    global counter
    for _ in range(100_000):
        counter += 1          # load, add, store: not atomic

threads = [threading.Thread(target=work) for _ in range(4)]
for t in threads: t.start()
for t in threads: t.join()
print(counter)
```

The expected result is 400000, but the printed value may be lower on some interpreter versions and builds. Whether lost updates actually appear depends on the CPython version and thread-switch timing, so correctness must never depend on it [Inference on observed frequency]. The fix is a lock:

```python
lock = threading.Lock()

def work_safe():
    global counter
    for _ in range(100_000):
        with lock:
            counter += 1
```

**Output** (after the fix)

```text
400000
```

The same defect in C:

```c
#include <pthread.h>
#include <stdio.h>

static long counter = 0;
static pthread_mutex_t lock = PTHREAD_MUTEX_INITIALIZER;

static void *worker(void *arg) {
    (void)arg;
    for (int i = 0; i < 100000; ++i) {
        pthread_mutex_lock(&lock);
        ++counter;
        pthread_mutex_unlock(&lock);
    }
    return NULL;
}

int main(void) {
    pthread_t t[4];
    for (int i = 0; i < 4; ++i) pthread_create(&t[i], NULL, worker, NULL);
    for (int i = 0; i < 4; ++i) pthread_join(t[i], NULL);
    printf("%ld\n", counter);
    return 0;
}
```

Compile with `gcc -std=c11 -pthread -O2 counter.c -o counter`.

**Output**

```text
400000
```

Detect races with ThreadSanitizer (`-fsanitize=thread`) or Helgrind (`valgrind --tool=helgrind`).

#### Deadlock

Deadlock is a state where tasks wait forever on each other. It requires four conditions simultaneously (the Coffman conditions): mutual exclusion, hold and wait, no preemption, and circular wait. Breaking any one prevents it.

```mermaid
flowchart LR
    T1[Thread 1] -->|holds| A[Lock A]
    T1 -->|waits for| B[Lock B]
    T2[Thread 2] -->|holds| B
    T2 -->|waits for| A
```

Common defenses:

- **Global lock ordering:** always acquire locks in the same order.
- **Timeouts:** use try-lock with a deadline and back off.
- **Fewer locks:** reduce shared state or use message passing.
- **Lock hierarchies** enforced by code review or static tools.

```python
import threading

a, b = threading.Lock(), threading.Lock()

def transfer_ordered(first, second):
    # Acquire in a fixed global order (by id) regardless of call order
    lo, hi = sorted((first, second), key=id)
    with lo:
        with hi:
            pass
```

#### Livelock and Starvation

**Livelock:** tasks keep changing state in response to each other without progress. **Starvation:** a task never receives the resource, for example a low-priority thread under constant higher-priority load. Fairness policies, randomized backoff, and bounded priorities mitigate both.

#### Priority Inversion

A high-priority task blocks on a lock held by a low-priority task, and a medium-priority task preempts the low-priority holder, indirectly delaying the high-priority task. The 1997 Mars Pathfinder resets are a well-known case. Mitigations are **priority inheritance** (the holder temporarily runs at the waiter's priority) and **priority ceiling** protocols.

```c
pthread_mutexattr_t attr;
pthread_mutexattr_init(&attr);
pthread_mutexattr_setprotocol(&attr, PTHREAD_PRIO_INHERIT);
pthread_mutex_init(&lock, &attr);
pthread_mutexattr_destroy(&attr);
```

### Synchronization Primitives

| Primitive | Purpose | Notes |
| --- | --- | --- |
| Mutex | Mutual exclusion around a critical section | Owned by the locking thread |
| Semaphore | Counting permits for a limited resource | Not owned, can be signaled by another thread |
| Condition variable | Wait for a predicate to become true | Always used with a mutex and a loop |
| Read-write lock | Many readers or one writer | Can starve writers |
| Barrier | All threads wait until everyone arrives | Phase-based parallel work |
| Event / flag | One-shot or resettable signal | Shutdown, ready notifications |
| Atomic operations | Lock-free updates of single variables | Memory ordering must be understood |

#### Condition Variables

Always wait in a loop, because wakeups can be spurious and the predicate may change between signal and wakeup.

```c
#include <pthread.h>
#include <stdbool.h>

static pthread_mutex_t m = PTHREAD_MUTEX_INITIALIZER;
static pthread_cond_t  cv = PTHREAD_COND_INITIALIZER;
static bool data_ready = false;
static int  sample;

void *consumer(void *arg) {
    (void)arg;
    pthread_mutex_lock(&m);
    while (!data_ready)                 /* loop guards against spurious wakeups */
        pthread_cond_wait(&cv, &m);     /* atomically unlocks m and sleeps */
    int v = sample;
    data_ready = false;
    pthread_mutex_unlock(&m);
    /* process v */
    (void)v;
    return NULL;
}

void producer_publish(int v) {
    pthread_mutex_lock(&m);
    sample = v;
    data_ready = true;
    pthread_cond_signal(&cv);
    pthread_mutex_unlock(&m);
}
```

#### Producer-Consumer with a Bounded Queue (Python)

The bounded queue is the core pattern for decoupling acquisition from processing. Its maximum size provides **backpressure**: when consumers fall behind, producers block or drop data instead of exhausting memory.

```python
import queue
import threading
import time

q: "queue.Queue[float | None]" = queue.Queue(maxsize=8)
SENTINEL = None

def producer():
    for i in range(5):
        q.put(20.0 + i)               # blocks when the queue is full
        time.sleep(0.01)
    q.put(SENTINEL)                    # tell the consumer to stop

def consumer():
    while True:
        item = q.get()
        if item is SENTINEL:
            break
        print(f"processed {item:.1f}")
        q.task_done()

t1 = threading.Thread(target=producer)
t2 = threading.Thread(target=consumer)
t1.start(); t2.start()
t1.join();  t2.join()
```

**Output**

```text
processed 20.0
processed 21.0
processed 22.0
processed 23.0
processed 24.0
```

Choosing what to do when a queue is full is a design decision: block the producer, drop the oldest sample, drop the newest, or raise an alarm. For control data, dropping stale samples is often better than delaying fresh ones.

```python
def put_latest(q: queue.Queue, item):
    """Keep only the freshest data when the consumer is slow."""
    while True:
        try:
            q.put_nowait(item)
            return
        except queue.Full:
            try:
                q.get_nowait()         # discard the oldest
            except queue.Empty:
                pass
```

#### Read-Write Access and Immutability

Shared data that never changes after publication needs no lock. Prefer passing immutable values or copies between threads. When updates are needed, replace a whole object atomically (publish a new immutable snapshot) rather than mutating shared structures piecemeal.

### Python Concurrency

#### The Global Interpreter Lock (GIL)

In standard CPython builds, the GIL allows only one thread to execute Python bytecode at a time. Threads therefore do not speed up pure-Python CPU-bound code, but they do overlap blocking I/O, because the GIL is released during many I/O calls and in many native extensions (such as NumPy operations). Recent CPython releases offer an optional free-threaded build without the GIL. Its availability, performance, and third-party package compatibility depend on the version, so verify support before relying on it [Unverified for specific packages].

| Workload | Recommended approach |
| --- | --- |
| Many concurrent network or serial waits | `asyncio` or `threading` |
| Blocking third-party library calls | `ThreadPoolExecutor` |
| CPU-bound pure Python | `multiprocessing` or `ProcessPoolExecutor` |
| Numeric arrays | NumPy, which releases the GIL in many operations |
| Hard real-time control | Not Python; use C on an RTOS or real-time Linux |

#### Thread Pools and Futures

```python
from concurrent.futures import ThreadPoolExecutor, as_completed
import random
import time

def read_device(name: str) -> tuple[str, float]:
    time.sleep(random.uniform(0.05, 0.15))     # simulated blocking I/O
    return name, 20.0 + random.random()

devices = [f"dev-{i}" for i in range(6)]
with ThreadPoolExecutor(max_workers=3) as pool:
    futures = {pool.submit(read_device, d): d for d in devices}
    for f in as_completed(futures):
        name, value = f.result()             # re-raises worker exceptions
        print(name, round(value, 2))
```

Output values are random and completion order varies. `f.result()` re-raises any exception raised inside the worker, so errors are not silently lost. Always set a bounded `max_workers` to avoid resource exhaustion.

#### Multiprocessing for CPU-Bound Work

```python
from concurrent.futures import ProcessPoolExecutor
import math

def heavy(n: int) -> float:
    return sum(math.sqrt(i) for i in range(n))

if __name__ == "__main__":                    # required on platforms that spawn processes
    with ProcessPoolExecutor() as pool:
        results = list(pool.map(heavy, [2_000_000] * 4))
    print(len(results))
```

**Output**

```text
4
```

Arguments and return values are pickled and copied between processes, so large data transfers are costly. Shared memory (`multiprocessing.shared_memory`) avoids copies for large arrays but reintroduces synchronization concerns.

#### Thread Safety in Python

Some operations on built-in types (such as `list.append`) are atomic in CPython due to the GIL, but relying on this is fragile, and compound operations like `x += 1` or check-then-act sequences are not atomic. Use locks, queues, or `threading.local` for per-thread state:

```python
import threading

ctx = threading.local()

def handler(request_id):
    ctx.id = request_id                # each thread sees its own copy
```

### Asynchronous Programming with `asyncio`

#### The Event Loop Model

An event loop runs one task at a time. When a task reaches `await` on an operation that is not ready (socket read, sleep), it yields control, and the loop runs another ready task. There is no preemption, so a task should never perform long blocking work between awaits.

```mermaid
sequenceDiagram
    participant L as Event loop
    participant A as Task A (poll sensor)
    participant B as Task B (MQTT publish)
    L->>A: run
    A->>L: await socket read (not ready)
    L->>B: run
    B->>L: await network send (not ready)
    Note over L: I/O readiness reported by OS (epoll/kqueue)
    L->>A: resume with data
    A->>L: await sleep(0.5)
    L->>B: resume after send completes
```

Under the hood, the loop uses OS readiness APIs (`epoll` on Linux, `kqueue` on BSD and macOS, IOCP on Windows) to wait on many file descriptors efficiently.

#### Coroutines, Tasks, and Gathering

```python
import asyncio
import random

async def poll_sensor(name: str, period: float, n: int) -> list[float]:
    values = []
    for _ in range(n):
        await asyncio.sleep(period)             # yields to the loop
        values.append(20.0 + random.random())
    return values

async def main():
    results = await asyncio.gather(
        poll_sensor("temp-A", 0.1, 3),
        poll_sensor("temp-B", 0.2, 3),
    )
    print([len(r) for r in results])

asyncio.run(main())
```

**Output**

```text
[3, 3]
```

Both sensors are polled concurrently, so total time is about the longest single task (0.6 s), not the sum.

Calling a coroutine function only creates a coroutine object. It runs when awaited or scheduled with `asyncio.create_task`. Forgetting `await` produces a "coroutine was never awaited" warning and a silent logic bug.

#### Structured Concurrency with `TaskGroup`

Python 3.11 added `asyncio.TaskGroup`, which guarantees that child tasks finish (or are cancelled) before the block exits and that errors propagate.

```python
import asyncio

async def worker(i: int):
    await asyncio.sleep(0.1 * i)
    if i == 2:
        raise ValueError("bad reading")
    return i

async def main():
    try:
        async with asyncio.TaskGroup() as tg:      # Python 3.11+
            for i in range(4):
                tg.create_task(worker(i))
    except* ValueError as eg:                      # exception groups, Python 3.11+
        print("failed:", [str(e) for e in eg.exceptions])

asyncio.run(main())
```

**Output**

```text
failed: ['bad reading']
```

When one task fails, the group cancels its siblings. This prevents orphaned background tasks, which are a frequent source of leaks in long-running gateways.

#### Timeouts and Cancellation

Every network or device operation should have a timeout.

```python
import asyncio

async def slow_read():
    await asyncio.sleep(10)

async def main():
    try:
        async with asyncio.timeout(1.0):           # Python 3.11+
            await slow_read()
    except TimeoutError:
        print("device timed out")

asyncio.run(main())
```

**Output**

```text
device timed out
```

On Python 3.10, use `asyncio.wait_for(slow_read(), timeout=1.0)` instead. Cancellation is delivered by raising `asyncio.CancelledError` inside the task at its next `await`. Cleanup belongs in `try/finally`, and `CancelledError` should be re-raised after cleanup, not swallowed.

```python
async def stream_worker():
    try:
        while True:
            await asyncio.sleep(1)
    finally:
        print("closing device handle")       # runs on cancellation too
```

#### Async Queues and Pipelines

```python
import asyncio

async def producer(q: asyncio.Queue):
    for i in range(5):
        await q.put(i)                        # waits if full: backpressure
    await q.put(None)

async def consumer(q: asyncio.Queue):
    while (item := await q.get()) is not None:
        print("got", item)

async def main():
    q = asyncio.Queue(maxsize=2)
    await asyncio.gather(producer(q), consumer(q))

asyncio.run(main())
```

**Output**

```text
got 0
got 1
got 2
got 3
got 4
```

#### Never Block the Event Loop

A blocking call inside a coroutine (such as `time.sleep`, a synchronous `requests.get`, or a heavy computation) stalls every other task.

```python
import asyncio
import time

async def bad():
    time.sleep(2)                 # WRONG: freezes the whole loop

async def good_io():
    await asyncio.sleep(2)        # yields

def blocking_call():
    time.sleep(2)                 # e.g., a vendor driver with no async API

async def good_offload():
    loop = asyncio.get_running_loop()
    await loop.run_in_executor(None, blocking_call)     # runs in a thread pool
    # Python 3.9+: await asyncio.to_thread(blocking_call)
```

CPU-bound work should go to a `ProcessPoolExecutor` through `run_in_executor`, since threads still contend on the GIL.

#### Async I/O: A TCP Server

```python
import asyncio

async def handle(reader: asyncio.StreamReader, writer: asyncio.StreamWriter):
    try:
        while line := await asyncio.wait_for(reader.readline(), timeout=30):
            writer.write(b"ACK:" + line)
            await writer.drain()             # respects flow control
    except asyncio.TimeoutError:
        pass
    finally:
        writer.close()
        await writer.wait_closed()

async def main():
    server = await asyncio.start_server(handle, "127.0.0.1", 9000)
    async with server:
        await server.serve_forever()

# asyncio.run(main())
```

A single thread can serve thousands of mostly idle connections, which suits gateways that maintain many device sessions. `await writer.drain()` matters: without it a slow client can cause unbounded buffering.

#### Mixing Threads and Async

Use `loop.call_soon_threadsafe` or `asyncio.run_coroutine_threadsafe` to hand results from a thread to the loop. Event loop objects and most asyncio primitives are **not** thread-safe.

```python
import asyncio
import threading

def hardware_thread(loop: asyncio.AbstractEventLoop, q: asyncio.Queue):
    for i in range(3):
        loop.call_soon_threadsafe(q.put_nowait, 20.0 + i)   # thread-safe handoff
    loop.call_soon_threadsafe(q.put_nowait, None)

async def main():
    q: asyncio.Queue = asyncio.Queue()
    loop = asyncio.get_running_loop()
    threading.Thread(target=hardware_thread, args=(loop, q), daemon=True).start()
    while (v := await q.get()) is not None:
        print("sample", v)

asyncio.run(main())
```

**Output**

```text
sample 20.0
sample 21.0
sample 22.0
```

### Concurrency in C

#### POSIX Threads Lifecycle

```c
#include <pthread.h>
#include <stdio.h>

typedef struct { int id; double result; } Job;

static void *run(void *arg) {
    Job *j = arg;
    j->result = j->id * 1.5;
    return NULL;
}

int main(void) {
    pthread_t th[3];
    Job jobs[3] = { {1, 0}, {2, 0}, {3, 0} };

    for (int i = 0; i < 3; ++i)
        if (pthread_create(&th[i], NULL, run, &jobs[i]) != 0) return 1;
    for (int i = 0; i < 3; ++i)
        pthread_join(th[i], NULL);

    for (int i = 0; i < 3; ++i) printf("%.1f\n", jobs[i].result);
    return 0;
}
```

**Output**

```text
1.5
3.0
4.5
```

Each thread receives a pointer to its own `Job`, so no sharing occurs. **Never pass the address of a loop variable or a stack variable that may go out of scope** while the thread might still read it. That is a classic lifetime bug.

Threads that are neither joined nor detached leak resources. Use `pthread_join` to wait, or `pthread_detach` if the result is not needed.

#### C11 Atomics and Memory Ordering

Atomic operations provide indivisible updates without a lock. The **memory order** governs visibility of other memory operations around the atomic.

```c
#include <stdatomic.h>
#include <stdbool.h>

static atomic_int  counter = 0;
static atomic_bool stop    = false;

void tick(void)       { atomic_fetch_add_explicit(&counter, 1, memory_order_relaxed); }
bool should_stop(void){ return atomic_load_explicit(&stop, memory_order_acquire); }
void request_stop(void){ atomic_store_explicit(&stop, true, memory_order_release); }
```

| Order | Guarantee |
| --- | --- |
| `memory_order_relaxed` | Atomicity only, no ordering of other accesses |
| `memory_order_acquire` (load) | Later accesses cannot move before the load |
| `memory_order_release` (store) | Earlier accesses cannot move after the store |
| `memory_order_seq_cst` (default) | Single total order, strongest and simplest |

Start with the default `seq_cst` and relax only with measurement and careful reasoning. A release store paired with an acquire load lets one thread publish data that another thread safely reads:

```c
static int payload;
static atomic_bool ready = false;

void publisher(void) {
    payload = 42;                                            /* ordinary write */
    atomic_store_explicit(&ready, true, memory_order_release);
}

int subscriber(void) {
    while (!atomic_load_explicit(&ready, memory_order_acquire)) { /* spin */ }
    return payload;                                          /* guaranteed to read 42 */
}
```

#### `volatile` Is Not Synchronization

In C, `volatile` prevents the compiler from optimizing away accesses (useful for memory-mapped registers and variables shared with ISRs on a single core). It does not provide atomicity or inter-thread memory ordering. Use `_Atomic` or locks for threads.

#### Lock-Free Single-Producer Single-Consumer Ring Buffer

A lock-free SPSC ring buffer is a standard way to pass samples from an ISR or acquisition thread to a consumer without blocking.

```c
#include <stdatomic.h>
#include <stdbool.h>
#include <stdint.h>

#define RB_SIZE 64                       /* must be a power of two */

typedef struct {
    uint16_t buf[RB_SIZE];
    _Atomic uint32_t head;               /* written only by the producer */
    _Atomic uint32_t tail;               /* written only by the consumer */
} Spsc;

bool spsc_push(Spsc *r, uint16_t v) {
    uint32_t h = atomic_load_explicit(&r->head, memory_order_relaxed);
    uint32_t t = atomic_load_explicit(&r->tail, memory_order_acquire);
    if (h - t == RB_SIZE) return false;                       /* full */
    r->buf[h & (RB_SIZE - 1)] = v;
    atomic_store_explicit(&r->head, h + 1, memory_order_release);
    return true;
}

bool spsc_pop(Spsc *r, uint16_t *out) {
    uint32_t t = atomic_load_explicit(&r->tail, memory_order_relaxed);
    uint32_t h = atomic_load_explicit(&r->head, memory_order_acquire);
    if (t == h) return false;                                 /* empty */
    *out = r->buf[t & (RB_SIZE - 1)];
    atomic_store_explicit(&r->tail, t + 1, memory_order_release);
    return true;
}
```

Free-running unsigned indices with wraparound work because $h - t$ remains correct modulo $2^{32}$. This design is correct only for exactly **one** producer and **one** consumer. Multiple producers or consumers require a different algorithm or a lock. Lock-free code is difficult to verify, so test it under ThreadSanitizer and stress tests on the target architecture.

#### Interrupts and Threads

An ISR interrupts whatever code is running. Sharing data with an ISR requires: minimal ISR work (set a flag, push to a buffer, signal a task), atomic or interrupt-disabled access to multi-word data, and no blocking calls or `malloc` inside the ISR. In an RTOS, use the ISR-safe API variants (for example FreeRTOS `xQueueSendFromISR`).

```c
/* FreeRTOS pattern: ISR defers work to a task */
void ADC_IRQHandler(void) {
    BaseType_t woken = pdFALSE;
    uint16_t sample = read_adc();
    xQueueSendFromISR(adc_queue, &sample, &woken);
    portYIELD_FROM_ISR(woken);           /* switch immediately if a higher-priority task woke */
}
```

### Real-Time Considerations

| Requirement | Guidance |
| --- | --- |
| Bounded latency | Use an RTOS or PREEMPT_RT Linux with `SCHED_FIFO` and pinned cores |
| Predictable timing | Avoid dynamic allocation, unbounded loops, and page faults in the real-time path |
| Periodic execution | Use absolute-time sleeps to avoid drift |
| Shared resources | Priority inheritance mutexes, short critical sections |
| Verification | Measure worst-case latency under load, for example with `cyclictest` |

A periodic loop should sleep until an absolute deadline so that execution-time variation does not accumulate as drift:

```c
#define _GNU_SOURCE
#include <time.h>

#define PERIOD_NS 10000000L                 /* 10 ms */

static void add_ns(struct timespec *t, long ns) {
    t->tv_nsec += ns;
    while (t->tv_nsec >= 1000000000L) { t->tv_nsec -= 1000000000L; t->tv_sec++; }
}

void control_loop(void) {
    struct timespec next;
    clock_gettime(CLOCK_MONOTONIC, &next);
    for (;;) {
        /* read sensors, compute, write actuators */
        add_ns(&next, PERIOD_NS);
        clock_nanosleep(CLOCK_MONOTONIC, TIMER_ABSTIME, &next, NULL);
    }
}
```

`CLOCK_MONOTONIC` is unaffected by wall-clock adjustments. In Python, the equivalent uses `time.monotonic()`, but interpreter pauses (garbage collection, GIL contention) make jitter unbounded in principle, so Python fits supervisory loops rather than hard real-time ones.

For periodic tasks under Rate Monotonic scheduling, a sufficient schedulability test (Liu and Layland) is:

$$U = \sum_{i=1}^{n} \frac{C_i}{T_i} \le n\left(2^{1/n} - 1\right)$$

where $C_i$ is worst-case execution time and $T_i$ the period. Earliest Deadline First on one processor is schedulable when $U \le 1$ under standard assumptions (independent, preemptible tasks, deadlines equal to periods). Blocking from shared locks adds terms not captured here.

### Design Patterns for Concurrent CPS Software

| Pattern | Description | CPS use |
| --- | --- | --- |
| Producer-consumer | Stages linked by bounded queues | Acquisition to processing to storage |
| Worker pool | Fixed set of workers pulling jobs | Parallel protocol conversion |
| Pipeline | Chain of stages each running concurrently | Calibrate, filter, detect, publish |
| Actor / message passing | Each actor owns state, communicates by messages | Device managers, per-asset agents |
| Publish-subscribe | Decoupled fan-out to subscribers | Telemetry distribution |
| Event loop (reactor) | One thread dispatches ready I/O events | Gateways with many connections |
| Watchdog | Independent monitor detects stalls | Restart hung tasks |
| Double buffering | Producer fills one buffer while consumer reads the other | Video, high-rate ADC frames |

```mermaid
flowchart LR
    S[Sensor reader thread] -->|bounded queue| F[Filter stage]
    F -->|bounded queue| D[Detect stage]
    D -->|bounded queue| P[Publisher: MQTT / DB]
    W[Watchdog] -. monitors heartbeats .-> S
    W -. monitors heartbeats .-> F
    W -. monitors heartbeats .-> D
    W -. monitors heartbeats .-> P
```

#### A Watchdog for Stalled Workers (Python)

```python
import threading
import time

class Heartbeat:
    def __init__(self):
        self._t = time.monotonic()
        self._lock = threading.Lock()

    def beat(self):
        with self._lock:
            self._t = time.monotonic()

    def age(self) -> float:
        with self._lock:
            return time.monotonic() - self._t

def watchdog(hb: Heartbeat, limit: float, on_stall):
    while True:
        time.sleep(limit / 4)
        if hb.age() > limit:
            on_stall()
            return
```

A software watchdog detects stalled threads, but it cannot recover from a frozen process or kernel. Hardware watchdog timers (`/dev/watchdog`) and process supervisors such as `systemd` cover those cases.

#### Graceful Shutdown

Use a shared signal that every worker checks, and join all threads with a timeout.

```python
import signal
import threading

stop = threading.Event()

def worker():
    while not stop.is_set():
        stop.wait(0.5)            # sleeps but wakes immediately on shutdown
    # release hardware, flush buffers here

signal.signal(signal.SIGTERM, lambda *_: stop.set())
signal.signal(signal.SIGINT,  lambda *_: stop.set())
```

### Choosing a Concurrency Model

| Situation | Suitable model |
| --- | --- |
| Thousands of idle network connections | `asyncio` (single thread) |
| A few blocking vendor libraries | Thread pool |
| Heavy numeric or pure-Python computation | Process pool or native code |
| Hard deadline control loop | C on RTOS or PREEMPT_RT, high-priority thread |
| Hardware event with microsecond response | ISR plus deferred task |
| Need fault isolation | Separate processes with IPC |

```mermaid
flowchart TD
    A[Concurrent work needed] --> B{Hard real-time deadline?}
    B -->|Yes| C[C on RTOS or PREEMPT_RT with priorities]
    B -->|No| D{CPU-bound?}
    D -->|Yes| E[Processes or native code / multiple cores]
    D -->|No| F{Async API available for the I/O?}
    F -->|Yes| G[asyncio]
    F -->|No| H[Thread pool]
```

### Testing and Debugging Concurrent Code

- **Reproducibility:** concurrency bugs depend on timing. Run tests many times, under load, and on the target hardware.
- **Sanitizers:** ThreadSanitizer (`-fsanitize=thread`) detects data races in C and C++. AddressSanitizer catches lifetime bugs such as use-after-free between threads.
- **Deterministic testing:** in `asyncio`, inject a fake clock or use `asyncio.sleep(0)` and controlled events instead of real sleeps. Prefer testing pure logic separately from the concurrent scaffolding.
- **Debug mode:** `python -X dev` and `PYTHONASYNCIODEBUG=1` (or `asyncio.run(main(), debug=True)`) report never-awaited coroutines and slow callbacks that block the loop.
- **Logging:** include thread or task identifiers and monotonic timestamps in log lines.
- **Stress and fuzzing:** add random delays at synchronization points to expose ordering assumptions.
- **Deadlock diagnosis:** attach a debugger and dump all thread stacks (`gdb -p PID`, then `thread apply all bt`; in Python, `faulthandler.dump_traceback_later` or `py-spy dump --pid PID`).

```python
import asyncio

async def test_timeout_path():
    async def never():
        await asyncio.Event().wait()
    try:
        await asyncio.wait_for(never(), timeout=0.05)
    except asyncio.TimeoutError:
        return True
    return False

assert asyncio.run(test_timeout_path())
```

### Common Pitfalls

- **Assuming atomicity:** `x += 1`, check-then-act, and read-modify-write sequences are not atomic without a lock or atomic type.
- **Holding locks during blocking calls:** doing network or disk I/O while holding a mutex stalls every waiter.
- **Lock ordering violations** that produce rare, production-only deadlocks.
- **Unbounded queues and thread creation:** these turn a slow consumer into a memory exhaustion failure.
- **Blocking the event loop** with synchronous calls inside coroutines.
- **Swallowed exceptions** in threads or fire-and-forget tasks. An unhandled exception in a thread ends only that thread and may go unnoticed.
- **Forgetting `CancelledError` semantics:** catching it broadly and continuing prevents shutdown.
- **Shared mutable defaults and globals** accessed from multiple threads.
- **Using `volatile` as a synchronization tool** in C.
- **Calling non-thread-safe or non-async-signal-safe functions** from signal handlers and ISRs (`printf`, `malloc`).
- **Sleeping for timing** (`sleep(1)` to "wait until ready") instead of waiting on an event or condition.
- **Relying on GIL behavior** for correctness, which is an implementation detail that can change.

### Best Practices Summary

- Prefer message passing and immutable data over shared mutable state, and where state must be shared, protect it with one clearly identified lock or use atomics with an understood memory order.
- Keep critical sections short, never block or perform I/O while holding a lock, and acquire multiple locks in a fixed global order.
- Bound every queue, thread pool, and connection count, and define an explicit overflow policy (block, drop oldest, drop newest, alarm).
- Put a timeout on every wait that touches a network, device, or lock.
- Use `asyncio` for many concurrent I/O waits, thread pools for blocking libraries, and processes or native code for CPU-bound work.
- Reserve hard real-time loops for C on an RTOS or PREEMPT_RT Linux with priority inheritance, locked memory, absolute-time periodic scheduling, and measured worst-case latency.
- Design shutdown and cancellation paths from the start, and always clean up in `finally` blocks or destructors.
- Add watchdogs at the software and hardware levels, and supervise processes with `systemd` or an equivalent.
- Test with sanitizers, stress, injected delays, and on target hardware, and log with task identifiers and monotonic timestamps.

**Conclusion**

Concurrency lets cyber-physical systems sample, compute, communicate, and react at the same time, but it converts simple sequential logic into a space of interleavings that must be reasoned about deliberately. Threads suit blocking I/O and native parallel code, `asyncio` suits large numbers of concurrent waits, processes provide isolation and CPU parallelism, and interrupts plus an RTOS deliver bounded response for control. Sound designs minimize shared state, bound every resource, enforce timeouts and orderly shutdown, and verify timing empirically on the target platform.

**Related Topics**

- Real-time scheduling theory: Rate Monotonic, EDF, and response-time analysis
- Worst-Case Execution Time (WCET) analysis
- RTOS internals: FreeRTOS, Zephyr, and priority protocols
- Lock-free and wait-free data structures
- The C11 and C++ memory models
- Actor frameworks and message brokers (MQTT, Kafka, ZeroMQ)
- Reactive programming and stream processing
- Distributed concurrency: consensus, clocks, and idempotency
- GPU and SIMD parallelism for signal processing and machine learning
- Formal verification and model checking of concurrent protocols
## Concurrency and Multithreading Fundamentals


### Overview

Concurrency underlies nearly every ROS2 node beyond the most trivial: a single node commonly juggles multiple subscriptions, timers, and service servers that may need to execute independently, and multi-node systems distribute work across processes that must synchronize through message passing rather than shared memory. This section covers foundational concurrency concepts — processes vs threads, race conditions, synchronization primitives, and blocking vs non-blocking operations — as language-agnostic prerequisites before their ROS2-specific application (executors, callback groups) in later material.

### Processes vs Threads

**Key Points**

- A **process** has its own isolated memory space; two processes cannot directly read or write each other's variables and must communicate through explicit inter-process communication (IPC) mechanisms — sockets, shared memory segments, pipes, or, in ROS2's case, DDS-based message passing over the network stack (even for same-machine communication, by default).
- A **thread** shares the memory space of its parent process; multiple threads within one process can directly read and write the same variables, which is the source of both thread's performance advantage (no serialization/copy needed to share data) and its central hazard (concurrent unsynchronized access corrupting that shared data).
- ROS2 nodes running as separate OS processes (the common case — each `ros2 run` invocation is its own process) achieve isolation "for free" at the cost of message-passing overhead; nodes composed into a single process (via component composition) share memory and can pass messages by pointer, trading isolation for performance.

```mermaid
flowchart TD
    subgraph "Process A (isolated memory)"
        T1[Thread 1]
        T2[Thread 2]
        SHARED[(Shared heap memory)]
        T1 <--> SHARED
        T2 <--> SHARED
    end
    subgraph "Process B (isolated memory)"
        T3[Thread 1]
    end
    SHARED -.no direct access.-> T3
    Process_A -.IPC / DDS message passing.-> Process_B
```

### Race Conditions

A race condition occurs when the correctness of a program depends on the relative timing or interleaving of concurrent operations on shared data, producing different (and often incorrect) results depending on scheduling, which can vary run to run.

**Example — an unsynchronized race**

```cpp
int counter = 0;  // shared across threads

void increment_many_times()
{
  for (int i = 0; i < 100000; ++i) {
    counter++;  // NOT atomic: read, increment, write — three separate steps
  }
}
```

If two threads call `increment_many_times()` concurrently, the final value of `counter` is frequently *less* than 200,000, since `counter++` is not a single indivisible CPU operation — it decomposes into a read, an increment, and a write, and two threads' reads can interleave such that one thread's increment is silently overwritten by the other's.

**Key Points**

- Race conditions are notoriously difficult to debug because their symptoms are non-deterministic and often don't reproduce reliably under a debugger, whose very presence can change timing enough to mask the bug (a phenomenon informally called a "Heisenbug").
- In ROS2 specifically, race conditions typically surface when multiple callbacks (subscription, timer, service) access the same node member variable and are permitted to run concurrently — either genuinely in parallel (`MultiThreadedExecutor` with a `ReentrantCallbackGroup`) or interleaved via re-entrancy.

### Mutexes and Locking

A mutex ("mutual exclusion") is the fundamental primitive for serializing access to shared data: a thread must acquire the mutex before touching the protected data, and other threads attempting to acquire the same mutex block until it is released.

**Example — protecting shared state with `std::mutex` (C++)**

```cpp
#include <mutex>

std::mutex mtx;
int counter = 0;

void increment_many_times()
{
  for (int i = 0; i < 100000; ++i) {
    std::lock_guard<std::mutex> lock(mtx);
    counter++;
  }
}
```

**Example — the Python equivalent with `threading.Lock`**

```python
import threading

lock = threading.Lock()
counter = 0

def increment_many_times():
    global counter
    for _ in range(100000):
        with lock:
            counter += 1
```

**Key Points**

- `std::lock_guard` (C++) and the `with lock:` context manager (Python) both implement RAII-style locking: the lock is acquired on construction/entry and automatically released on destruction/exit, including when an exception is thrown — this prevents the common bug of manually calling `unlock()` and forgetting to do so on an error path, which would leave the mutex permanently held (deadlocking every future acquirer).
- Holding a lock for the shortest possible duration — locking only around the actual shared-data access, not around unrelated slow operations (network calls, logging, sleeping) — is standard practice, since a long-held lock serializes threads that could otherwise proceed independently, reducing the concurrency benefit that threading was meant to provide.

### Deadlock

Deadlock occurs when two or more threads each hold a lock the other needs, so neither can proceed — a permanent stall rather than a transient race.

**Example — classic two-mutex deadlock**

```cpp
std::mutex mutex_a, mutex_b;

void thread_1() {
  std::lock_guard<std::mutex> lock_a(mutex_a);
  std::lock_guard<std::mutex> lock_b(mutex_b);  // waits for mutex_b
}

void thread_2() {
  std::lock_guard<std::mutex> lock_b(mutex_b);
  std::lock_guard<std::mutex> lock_a(mutex_a);  // waits for mutex_a, held by thread_1
}
```

If `thread_1` acquires `mutex_a` and `thread_2` simultaneously acquires `mutex_b`, each then blocks waiting for the lock the other already holds — neither releases, so both threads stall indefinitely.

**Key Points**

- The standard prevention strategy is establishing a consistent global lock-acquisition order across all code paths (e.g., "always acquire `mutex_a` before `mutex_b`, never the reverse"), eliminating the circular-wait condition required for deadlock.
- `std::scoped_lock` (C++17) can acquire multiple mutexes atomically in a deadlock-safe manner, internally handling ordering, and is preferable to manually nesting `lock_guard`s when multiple mutexes must be held simultaneously.

### Atomics

For simple data (flags, counters, single primitive values), atomic operations provide lock-free synchronization by leveraging CPU instructions that perform read-modify-write as a single indivisible step.

**Example — `std::atomic` (C++)**

```cpp
#include <atomic>

std::atomic<int> counter{0};

void increment_many_times()
{
  for (int i = 0; i < 100000; ++i) {
    counter++;  // atomic increment, no mutex needed
  }
}
```

**Key Points**

- Atomics are generally faster than mutexes for simple single-variable updates, since they avoid the overhead of OS-level lock acquisition/contention handling, but they only protect the single atomic variable itself — they cannot atomically coordinate updates across *multiple* related variables, which still requires a mutex.
- Python's `threading` module does not provide a direct `std::atomic` equivalent for arbitrary types; simple integer increments in CPython are *often* effectively atomic due to the GIL (see below), but this is an implementation detail rather than a documented guarantee, so explicit locking remains the portable, correct approach in Python.

### Python's Global Interpreter Lock (GIL)

**Key Points**

- CPython's GIL ensures only one thread executes Python bytecode at a time, which means Python threads do not provide true parallel execution for CPU-bound pure-Python code, regardless of how many CPU cores are available.
- The GIL *is* released during blocking I/O operations (file reads, network calls, `time.sleep`) and within many C-extension operations (NumPy array operations, for instance), which is why Python threading remains useful for I/O-bound concurrency despite the GIL.
- [Inference] This is a primary reason ROS2 systems needing genuine CPU-bound parallelism in Python typically distribute that work across separate OS processes (separate nodes, or `multiprocessing`) rather than threads within one `rclpy` node — a distinction directly relevant to designing `rclpy` node architectures under a `MultiThreadedExecutor`.

### Blocking vs Non-Blocking Operations

**Key Points**

- A **blocking** call does not return control to the caller until the operation completes — e.g., waiting for a service response synchronously — which, if performed inside a single-threaded callback, prevents that thread from processing any other callbacks until it returns.
- A **non-blocking** (asynchronous) call returns immediately, with the result delivered later via a callback, future, or polling mechanism, allowing the calling thread to continue other work in the meantime.
- ROS2 service clients expose both patterns: `call()` blocks the calling thread until a response arrives (and is disallowed from within a node's own callback under a `SingleThreadedExecutor`, since it would deadlock the node against itself), while `call_async()` returns a future immediately, to be awaited or polled separately.

### Condition Variables

A condition variable allows a thread to block until notified that some condition has become true, avoiding the CPU waste of a busy-wait polling loop.

**Example — producer/consumer pattern (C++)**

```cpp
std::mutex mtx;
std::condition_variable cv;
std::queue<int> data_queue;

void producer() {
  {
    std::lock_guard<std::mutex> lock(mtx);
    data_queue.push(42);
  }
  cv.notify_one();
}

void consumer() {
  std::unique_lock<std::mutex> lock(mtx);
  cv.wait(lock, [] { return !data_queue.empty(); });
  int value = data_queue.front();
  data_queue.pop();
}
```

**Key Points**

- `cv.wait(lock, predicate)` atomically releases the lock while waiting and reacquires it upon waking, and the predicate form re-checks the condition after each wake to guard against *spurious wakeups* — a documented possibility where the OS wakes a waiting thread without an actual `notify` having occurred, so the condition must always be explicitly re-verified rather than assumed true after waking.

### Common Pitfalls

| Symptom | Cause | Fix |
| --- | --- | --- |
| Non-deterministic, occasionally-wrong output | Race condition on unsynchronized shared state | Identify all shared-state access points; protect with a mutex or replace with atomics |
| Program freezes permanently under load | Deadlock from inconsistent lock-acquisition ordering | Enforce a global lock ordering, or use `std::scoped_lock` for multi-mutex acquisition |
| Multithreading shows no speedup for CPU-bound Python code | GIL serializing Python bytecode execution across threads | Use `multiprocessing`, separate nodes/processes, or GIL-releasing C-extensions (NumPy) |
| Node hangs when calling a service from within its own callback | Synchronous `call()` invoked inside a `SingleThreadedExecutor` callback, blocking the only thread that could process the response | Use `call_async()` with a future, or move to a `MultiThreadedExecutor`/separate callback group |
| Condition variable wait wakes but data isn't actually ready | Spurious wakeup not guarded against | Always use the predicate-checking overload of `wait()`, never a bare `wait()` followed by unconditional proceeding |

**Related Topics**

- **`rclcpp`/`rclpy` Executors and Callback Groups**
- **Synchronous vs Asynchronous Service Calls in ROS2**
- **`std::future`/`std::promise` and Python `concurrent.futures`**
- **Lock-Free Data Structures and Their Applicability to Real-Time Robotics**
- **Real-Time Scheduling Considerations for Control Loops**
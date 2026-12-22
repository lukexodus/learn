## Race Conditions, Deadlocks, and Livelocks


Robotic and automation software is concurrent by nature. Sensor drivers publish data asynchronously, control loops run at fixed rates, planners run in background threads, and fleets of robots compete for shared physical resources such as corridors, docking stations, and tool changers. When several threads, processes, or agents touch shared state without proper coordination, three classes of failure appear: **race conditions** (wrong results from unlucky timing), **deadlocks** (everyone waits forever), and **livelocks** (everyone keeps moving but nothing gets done). This reference covers definitions, mechanics, code, detection, prevention, and the robotics-specific forms of each hazard.

**Key Points**

- A **race condition** is a correctness bug whose outcome depends on the relative timing of concurrent operations. A **data race** is the narrower, formally defined case of unsynchronized conflicting memory accesses.
- A **deadlock** requires four simultaneous conditions (Coffman conditions). Breaking any one of them prevents deadlock.
- A **livelock** is active, non-blocked non-progress, typically caused by symmetric, overly polite reactions to contention.
- All three are non-deterministic. Passing tests do not prove their absence, so prevention by design and tool-assisted detection matter more than testing alone.
- The behavior described here may vary by language runtime, compiler, operating system scheduler, and hardware architecture. Validate on your target platform.

---

### Concurrency Foundations

**Terminology refresher**

| Term | Meaning |
| --- | --- |
| Shared mutable state | Data that more than one thread can read and at least one can write |
| Critical section | A region of code that must not be executed by more than one thread at a time |
| Mutex (mutual exclusion lock) | A primitive that grants one thread at a time access to a critical section |
| Atomic operation | An operation that appears indivisible to all other threads |
| Happens-before | A partial ordering guaranteeing that the effects of one operation are visible to another |
| Interleaving (schedule) | One specific ordering of the instructions of multiple threads |

**Why interleavings matter**

Given $n$ threads each executing $m$ atomic steps, the number of distinct interleavings is:

$$N = \frac{(n \cdot m)!}{(m!)^n}$$

For two threads with three steps each (for example, load, add, store), $N = \frac{6!}{(3!)^2} = 20$. Only 2 of those 20 interleavings (the two fully serialized ones) produce the correct result for an increment of a shared counter. Real schedulers do not pick interleavings uniformly, so this is an illustration of the size of the space rather than a probability estimate. It does show why a bug can hide for months and then appear in production.

---

### Race Conditions

#### Data Race vs. Race Condition

- **Data race**: two or more threads access the same memory location concurrently, at least one access is a write, and there is no happens-before ordering between them. In C and C++, a data race is undefined behavior.
- **Race condition (general)**: the program's correctness depends on timing or ordering, even if every individual memory access is properly synchronized. A program can have race conditions without data races (for example, correctly locked individual operations that are composed incorrectly) and, in principle, data races that appear benign but are not guaranteed to be.

Eliminating data races is necessary but not sufficient. The logic built on top of synchronized primitives must also be atomic where required.

#### Pattern 1: Lost Update (Read-Modify-Write)

`counter++` compiles to three conceptual steps: load, add, store. Two threads interleaving these steps can overwrite each other's results.

**Example**

```cpp
#include <iostream>
#include <thread>

int counter = 0;  // shared, unsynchronized: a data race (undefined behavior)

void work() {
    for (int i = 0; i < 1'000'000; ++i) {
        ++counter;
    }
}

int main() {
    std::thread a(work), b(work);
    a.join();
    b.join();
    std::cout << "counter = " << counter << "\n";
}
```

**Output**



```
counter = 1187342
```

The value is typically less than 2000000 and differs from run to run. Compiler optimization may change the observed behavior, since undefined behavior permits any outcome.

**Fix A: atomic operation**

```cpp
#include <atomic>
std::atomic<int> counter{0};

void work() {
    for (int i = 0; i < 1'000'000; ++i) {
        counter.fetch_add(1, std::memory_order_relaxed);
    }
}
```

**Fix B: mutex**

```cpp
#include <mutex>
int counter = 0;
std::mutex counter_mtx;

void work() {
    for (int i = 0; i < 1'000'000; ++i) {
        std::lock_guard<std::mutex> guard(counter_mtx);
        ++counter;
    }
}
```

An atomic counter is cheaper for a single variable. A mutex is required when several variables must change together as one invariant.

In CPython, `x += 1` on a shared integer is also not atomic, because it spans multiple bytecode instructions. The Global Interpreter Lock (GIL) makes crashes rarer but does not make compound operations safe.

#### Pattern 2: Check-Then-Act (TOCTOU)

A condition is checked, then an action is taken on the assumption the condition still holds. Between the check and the act, another thread invalidates it. This is the most common race in resource-claiming logic, such as claiming a gripper, a charging dock, or a task from a queue.

**Example**

```python
import threading, time

class Gripper:
    def __init__(self):
        self.owner = None

    def try_claim(self, who):
        if self.owner is None:        # check
            time.sleep(0.001)         # models latency between check and act
            self.owner = who          # act
            return True
        return False

gripper = Gripper()
results = {}

def worker(name):
    results[name] = gripper.try_claim(name)

threads = [threading.Thread(target=worker, args=(n,)) for n in ("arm_1", "arm_2")]
for t in threads: t.start()
for t in threads: t.join()
print(results)
```

**Output**



```
{'arm_1': True, 'arm_2': True}
```

Both arms believe they own the gripper. The artificial `sleep` widens the window, and in real systems the window is narrower but never zero.

**Fix: make check and act one atomic critical section**

```python
import threading

class Gripper:
    def __init__(self):
        self._lock = threading.Lock()
        self.owner = None

    def try_claim(self, who):
        with self._lock:
            if self.owner is None:
                self.owner = who
                return True
            return False

    def release(self, who):
        with self._lock:
            if self.owner == who:
                self.owner = None
```

#### Pattern 3: Torn Reads of Multi-Word Data

A pose estimate is typically a struct of several fields. If an odometry thread writes `x`, `y`, `theta` while a planner thread reads them, the reader can observe a mixture of old and new values, such as a position from time $t$ with a heading from time $t+1$. Hardware guarantees atomicity only for naturally aligned, word-sized accesses, and there is no such guarantee for a whole struct.

**Example (mutex-guarded snapshot)**

```cpp
#include <mutex>

struct Pose { double x, y, theta; };

class PoseEstimate {
public:
    void update(const Pose& p) {
        std::lock_guard<std::mutex> g(m_);
        pose_ = p;                      // copy only, keep the critical section tiny
    }
    Pose snapshot() const {
        std::lock_guard<std::mutex> g(m_);
        return pose_;                   // reader gets a consistent copy
    }
private:
    mutable std::mutex m_;
    Pose pose_{};
};
```

Alternatives for latency-sensitive loops include double or triple buffering, publishing an immutable snapshot through an atomic pointer swap (for example, `std::atomic<std::shared_ptr<T>>` in C++20), and message passing with queues.

#### Pattern 4: Visibility and Reordering

Compilers and CPUs reorder memory operations. Without synchronization, there is no guarantee that a reader sees writes in the order the writer issued them, or sees them at all.

**Example (broken publication)**

```cpp
int  payload = 0;
bool ready   = false;   // plain bool: no ordering guarantee

// Thread A (producer)
payload = 42;
ready   = true;

// Thread B (consumer)
while (!ready) { }      // may spin forever or see ready==true with stale payload
use(payload);
```

**Fix: release/acquire ordering**

```cpp
#include <atomic>

int payload = 0;
std::atomic<bool> ready{false};

// Thread A
payload = 42;
ready.store(true, std::memory_order_release);

// Thread B
while (!ready.load(std::memory_order_acquire)) { }
use(payload);            // guaranteed to observe 42
```

The release store makes all earlier writes visible to any thread whose acquire load observes `true`. This is a happens-before edge.

#### Pattern 5: The ABA Problem

In lock-free structures using compare-and-swap (CAS), a thread reads value `A`, is preempted, and other threads change it to `B` and back to `A`. The first thread's CAS succeeds because the value matches, but the surrounding structure may have changed. Typical mitigations are version-tagged pointers, hazard pointers, and epoch-based reclamation. Hand-written lock-free code is error-prone, so prefer vetted libraries.

#### Detection Tools for Races

| Tool | Platform | Usage |
| --- | --- | --- |
| ThreadSanitizer (TSan) | C, C++, Go, Rust (nightly) | Compile with `-fsanitize=thread` |
| Helgrind / DRD | Valgrind (C, C++) | `valgrind --tool=helgrind ./app` |
| Go race detector | Go | `go test -race`, `go run -race` |
| Loom | Rust | Exhaustively explores interleavings of small concurrent models |
| rr chaos mode | Linux | Records execution with randomized scheduling for replay debugging |
| Stress and fuzz scheduling | Any | Random sleeps or yields injected at synchronization points |

Dynamic tools only observe executed interleavings, so a clean run is evidence rather than proof. Expect a runtime slowdown when a sanitizer is enabled.

#### Prevention Strategies for Races

1. **Avoid sharing**: use thread-confined data, with each robot subsystem owning its state.
2. **Avoid mutation**: use immutable messages and snapshots.
3. **Message passing**: communicate through queues or topics instead of shared memory. This is the dominant model in ROS 2 and actor frameworks.
4. **Synchronize**: use mutexes for multi-variable invariants and atomics for single variables.
5. **Make compound operations atomic**: use compare-and-swap, transactions, or a single lock around check-and-act.
6. **Use language-level safety**: Rust's ownership rules (`Send`/`Sync`) prevent data races at compile time, but they do not prevent deadlocks or higher-level race conditions.

---

### Deadlocks

A **deadlock** is a state in which a set of threads are each blocked waiting for a resource held by another thread in the set, so none can ever proceed.

#### The Coffman Conditions

All four must hold simultaneously for a deadlock to occur:

| Condition | Meaning | How to break it |
| --- | --- | --- |
| Mutual exclusion | A resource can be held by only one thread at a time | Use lock-free or shareable resources where feasible |
| Hold and wait | A thread holds one resource while waiting for another | Acquire all resources atomically, or release before waiting |
| No preemption | Resources cannot be forcibly taken away | Use timeouts and `try_lock` with rollback |
| Circular wait | A cycle exists in the wait-for relationships | Impose a global lock ordering |

#### Resource Allocation Graph

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 560 300" width="560" height="300" role="img">
<title>Resource Allocation Graph with Cycle (svg_diagram)</title>
<rect x="0" y="0" width="560" height="300" fill="#fafafa" />
<text x="280" y="24" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111111">Resource Allocation Graph with Cycle (svg_diagram)</text>
<rect x="100" y="50" width="60" height="60" fill="#ffffff" stroke="#333333" stroke-width="2" />
<text x="130" y="85" text-anchor="middle" font-family="sans-serif" font-size="14" fill="#111111">R1</text>
<circle cx="430" cy="80" r="32" fill="#ffffff" stroke="#333333" stroke-width="2" />
<text x="430" y="85" text-anchor="middle" font-family="sans-serif" font-size="14" fill="#111111">T1</text>
<rect x="400" y="210" width="60" height="60" fill="#ffffff" stroke="#333333" stroke-width="2" />
<text x="430" y="245" text-anchor="middle" font-family="sans-serif" font-size="14" fill="#111111">R2</text>
<circle cx="130" cy="240" r="32" fill="#ffffff" stroke="#333333" stroke-width="2" />
<text x="130" y="245" text-anchor="middle" font-family="sans-serif" font-size="14" fill="#111111">T2</text>
<line x1="160" y1="80" x2="396" y2="80" stroke="#333333" stroke-width="2" marker-end="url(#arrow)" />
<text x="280" y="68" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">held by</text>
<line x1="430" y1="112" x2="430" y2="206" stroke="#333333" stroke-width="2" stroke-dasharray="6 4" marker-end="url(#arrow)" />
<text x="442" y="165" text-anchor="start" font-family="sans-serif" font-size="12" fill="#111111">requests</text>
<line x1="400" y1="240" x2="166" y2="240" stroke="#333333" stroke-width="2" marker-end="url(#arrow)" />
<text x="280" y="262" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">held by</text>
<line x1="130" y1="208" x2="130" y2="114" stroke="#333333" stroke-width="2" stroke-dasharray="6 4" marker-end="url(#arrow)" />
<text x="118" y="165" text-anchor="end" font-family="sans-serif" font-size="12" fill="#111111">requests</text>
</svg>

Solid arrows show a resource assigned to a thread, and dashed arrows show a thread requesting a resource. A cycle in this graph, with single-instance resources, means deadlock.

#### Classic Example: Lock-Order Inversion

Two tasks need both the arm and the gripper, but acquire them in opposite orders.

**Example**

```cpp
#include <chrono>
#include <mutex>
#include <thread>
using namespace std::chrono_literals;

std::mutex arm_mtx, gripper_mtx;

void pick_task() {
    std::lock_guard<std::mutex> a(arm_mtx);
    std::this_thread::sleep_for(10ms);           // widens the race window
    std::lock_guard<std::mutex> g(gripper_mtx);  // blocks forever
    // ... move arm and close gripper
}

void place_task() {
    std::lock_guard<std::mutex> g(gripper_mtx);
    std::this_thread::sleep_for(10ms);
    std::lock_guard<std::mutex> a(arm_mtx);      // blocks forever
    // ... open gripper and retract arm
}

int main() {
    std::thread t1(pick_task), t2(place_task);
    t1.join();
    t2.join();                                   // never returns
}
```

```mermaid
sequenceDiagram
    participant T1 as Thread 1 - Pick Task
    participant MA as Mutex Arm
    participant MG as Mutex Gripper
    participant T2 as Thread 2 - Place Task
    T1->>MA: lock acquired
    T2->>MG: lock acquired
    T1->>MG: lock requested, blocks
    T2->>MA: lock requested, blocks
    Note over T1,T2: Circular wait. Neither thread can proceed.
```

**Fix A: acquire both locks atomically with `std::scoped_lock`**

```cpp
void pick_task() {
    std::scoped_lock lock(arm_mtx, gripper_mtx);  // deadlock-avoidance algorithm
    // ...
}
void place_task() {
    std::scoped_lock lock(gripper_mtx, arm_mtx);  // order of arguments is irrelevant
    // ...
}
```

`std::scoped_lock` with multiple mutexes uses a deadlock-avoidance algorithm equivalent to `std::lock`, so argument order does not matter.

**Fix B: global lock ordering (lock hierarchy)**

Define a total order (for example, `arm_mtx` before `gripper_mtx`) and require every code path to follow it. In Python, a simple ordering helper is:

```python
import threading
from contextlib import ExitStack, contextmanager

@contextmanager
def acquire_ordered(*locks):
    ordered = sorted(locks, key=id)       # consistent total order within a process
    with ExitStack() as stack:
        for lk in ordered:
            stack.enter_context(lk)
        yield

arm_lock, gripper_lock = threading.Lock(), threading.Lock()

def pick():
    with acquire_ordered(arm_lock, gripper_lock):
        ...

def place():
    with acquire_ordered(gripper_lock, arm_lock):   # same effective order
        ...
```

**Fix C: timeout with rollback (breaks "no preemption")**

```python
import threading, time, random

def try_both(lock_a, lock_b, timeout=0.05):
    if lock_a.acquire(timeout=timeout):
        try:
            if lock_b.acquire(timeout=timeout):
                return True               # caller must release both
        finally:
            pass
        lock_a.release()                  # roll back: release what we hold
    return False

# Caller retries with randomized backoff to avoid a livelock (see Livelocks section)
while not try_both(arm_lock, gripper_lock):
    time.sleep(random.uniform(0, 0.02))
try:
    ...                                   # critical work
finally:
    gripper_lock.release()
    arm_lock.release()
```

#### Other Deadlock Forms

- **Self-deadlock**: a thread locks a non-recursive mutex it already holds. Avoid re-entrancy by splitting public (locking) and private (non-locking) methods.
- **Callback-under-lock**: invoking user callbacks or virtual methods while holding a lock. If the callback takes another lock or re-enters the object, deadlock can follow. Copy the needed data, release the lock, then call out.
- **Condition-variable mistakes**: waiting without a predicate loop leads to lost wakeups, which produce a hang that looks like deadlock.
- **Database deadlocks**: transactions lock rows in conflicting orders. Most databases detect the cycle and abort one transaction as the victim, so applications must be prepared to retry.

#### Robotics Case: Blocking Service Calls in Callbacks (ROS 2)

In a single-threaded executor, only one callback runs at a time. If a callback synchronously waits for a service response, the thread that would deliver that response is the one that is blocked.

**Example (problematic pattern)**

```python
from rclpy.node import Node
from std_srvs.srv import SetBool

class BadNode(Node):
    def __init__(self):
        super().__init__('bad_node')
        self.cli = self.create_client(SetBool, 'toggle_gripper')
        self.create_timer(1.0, self.on_timer)

    def on_timer(self):
        # Synchronous wait inside a callback, on a single-threaded executor
        result = self.cli.call(SetBool.Request(data=True))   # can block forever
        self.get_logger().info(f'result: {result.success}')
```

**Fix: asynchronous call with a completion callback**

```python
class GoodNode(Node):
    def __init__(self):
        super().__init__('good_node')
        self.cli = self.create_client(SetBool, 'toggle_gripper')
        self.create_timer(1.0, self.on_timer)

    def on_timer(self):
        future = self.cli.call_async(SetBool.Request(data=True))
        future.add_done_callback(self.on_response)           # never blocks the executor

    def on_response(self, future):
        self.get_logger().info(f'result: {future.result().success}')
```

Alternatively, use a `MultiThreadedExecutor` with the client placed in a separate `ReentrantCallbackGroup`, so another thread can process the response. Exact executor and callback-group semantics vary across ROS 2 distributions, so consult the documentation for your release.

#### Detection

**Wait-for graph cycle detection.** Model each blocked thread as a node with an edge to the thread whose resource it awaits, then search for a cycle.

```python
def find_cycle(graph):
    state = {}      # node -> 1 (visiting) or 2 (done)
    stack = []

    def dfs(node):
        state[node] = 1
        stack.append(node)
        for nxt in graph.get(node, ()):
            if state.get(nxt) == 1:
                return stack[stack.index(nxt):] + [nxt]
            if nxt not in state:
                cycle = dfs(nxt)
                if cycle:
                    return cycle
        stack.pop()
        state[node] = 2
        return None

    for n in list(graph):
        if n not in state:
            cycle = dfs(n)
            if cycle:
                return cycle
    return None

wait_for = {
    "ArmController":  ["GripperService"],
    "GripperService": ["VisionPipeline"],
    "VisionPipeline": ["ArmController"],
    "Logger":         [],
}
print(find_cycle(wait_for))
```

**Output**



```
['ArmController', 'GripperService', 'VisionPipeline', 'ArmController']
```

**Practical tools**

| Tool | Notes |
| --- | --- |
| Thread dumps (`gdb` with `thread apply all bt`, `jstack`, `py-spy dump`) | Show where each thread is blocked. Java's `jstack` reports detected Java-level deadlocks |
| ThreadSanitizer | Reports potential lock-order inversions even if the deadlock did not occur in that run |
| Linux `lockdep` | Kernel-level lock-dependency validator for kernel code |
| Watchdog timers | Detect lack of heartbeat from a control loop and trigger a safe state |

#### Avoidance: The Banker's Algorithm

Deadlock avoidance grants a request only if the resulting state is **safe**, meaning some ordering exists in which every thread can finish. For each thread $i$:

$$\text{Need}_i = \text{Max}_i - \text{Allocation}_i$$

Starting with $\text{Work} = \text{Available}$, a state is safe if threads can be ordered so that each satisfies $\text{Need}_i \le \text{Work}$, after which $\text{Work}$ increases by $\text{Allocation}_i$. The algorithm needs advance knowledge of maximum demands, so it is rarely used in general-purpose software but appears in resource-planning logic for fixed, known workloads.

#### Recovery

When prevention fails, recover safely: abort and retry a victim operation, use lease timeouts on resources, restart the stalled component, or drive actuators to a safe state. In robotics, recovery must never leave hardware in a hazardous state, such as a powered actuator with no controlling process.

---

### Livelocks

In a **livelock**, threads are not blocked. They actively change state in response to each other, yet none makes progress. The everyday analogy is two people in a hallway who both step aside in the same direction, repeatedly.

#### Typical Causes

- Symmetric retry logic (`try_lock`, back off, retry) with identical timing on every participant.
- Mutual yielding in multi-robot path planning, where two robots each give way to the other.
- Retry storms, where many clients retry a failing service at the same moments and keep it overloaded.
- Unbounded optimistic-concurrency retries under heavy contention.
- Leader-election split votes, where several candidates repeatedly start elections at the same time.

#### Deterministic Demonstration

**Example**

```python
import random

def simulate(policy, max_rounds=20, seed=0):
    """Two robots meet at a one-cell-wide passage.
    Each round, each robot either advances or yields.
    Progress happens only if exactly one robot advances."""
    rng = random.Random(seed)
    for round_no in range(1, max_rounds + 1):
        a = policy(rng, "A", round_no)
        b = policy(rng, "B", round_no)
        if a != b:
            return round_no          # exactly one advanced: passage resolved
    return None                      # no progress: livelock

def symmetric(rng, name, round_no):
    return round_no % 2 == 0         # both yield on odd rounds, both advance on even

def randomized(rng, name, round_no):
    return rng.random() < 0.5        # independent coin flip

print("symmetric :", simulate(symmetric))
print("randomized:", simulate(randomized))
```

**Output**



```
symmetric : None
randomized: 1
```

The symmetric policy never resolves, because both robots always make the same choice. The exact round for the randomized policy depends on the seed. If each robot advances with probability $p$, the chance of progress per round is $2p(1-p)$, which is maximized at $p = 0.5$, giving an expected resolution time of:

$$E[\text{rounds}] = \frac{1}{2p(1-p)} = 2$$

#### Prevention Strategies for Livelocks

1. **Randomized backoff**: break symmetry with random delays. The standard form is exponential backoff with full jitter:

$$\text{delay}_k = \text{Uniform}\left(0,\ \min\left(T_{max},\ T_0 \cdot 2^{k}\right)\right)$$

where $k$ is the retry count, $T_0$ is the base delay, and $T_{max}$ caps the wait.

2. **Deterministic tie-breaking**: use a priority or unique ID (for example, the lower robot ID proceeds first) so exactly one participant wins.
3. **Bounded retries**: after a limit, escalate to a coordinator, fail explicitly, or enter a safe state.
4. **Central arbitration**: use a traffic manager, lock service, or token holder to grant access.
5. **Progress monitoring**: track a counter of completed work and alert when CPU is busy but the counter is flat.

**Example (jittered retry helper)**

```python
import random, time

def retry_with_backoff(operation, max_attempts=8, base=0.01, cap=1.0):
    for attempt in range(max_attempts):
        if operation():
            return True
        ceiling = min(cap, base * (2 ** attempt))
        time.sleep(random.uniform(0, ceiling))   # full jitter
    return False                                  # bounded: caller escalates
```

Randomized leader-election timeouts, as used by Raft, and randomized backoff in Ethernet's CSMA/CD are well-known production uses of the same idea.

---

### Related Hazards: Starvation and Priority Inversion

**Starvation**: a thread is perpetually denied a resource even though the system as a whole makes progress. Examples include a writer starved by a continuous stream of readers under a reader-preferring lock, or a low-priority task that never gets CPU time. Fair locks, aging (gradually raising a waiting task's priority), and bounded waiting mitigate it.

**Priority inversion**: a high-priority task blocks on a lock held by a low-priority task, while a medium-priority task preempts the low-priority holder, so the high-priority task is effectively delayed by the medium one. The 1997 Mars Pathfinder resets are a widely documented case. The standard remedies are **priority inheritance** and **priority ceiling** protocols. On POSIX systems:

```cpp
#include <pthread.h>

pthread_mutex_t m;
pthread_mutexattr_t attr;
pthread_mutexattr_init(&attr);
pthread_mutexattr_setprotocol(&attr, PTHREAD_PRIO_INHERIT);  // priority inheritance
pthread_mutex_init(&m, &attr);
```

Priority inversion is neither a deadlock nor a livelock, but it is a frequent cause of missed deadlines in real-time control loops.

---

### Distributed Systems Perspective

In distributed robot fleets and microservice-style automation platforms, there is no shared memory and no global lock, but the same hazards reappear at larger scale, with added complications from network delay, partial failure, and clock uncertainty.

| Hazard | Distributed form | Typical mitigation |
| --- | --- | --- |
| Race condition | Two agents claim the same task, or two writers update the same record from stale reads | Optimistic concurrency with version numbers, compare-and-swap, single-writer ownership |
| Stale lock holder | A process pauses, its lease expires, it resumes and still believes it holds the lock | Leases with **fencing tokens** checked by the resource |
| Deadlock | Services or transactions wait on each other across nodes | Timeouts, lease expiry, global ordering of resource acquisition, deadlock detection with victim abort |
| Livelock | Retry storms, split-vote elections | Jittered exponential backoff, randomized election timeouts, rate limiting, circuit breakers |

**Example (optimistic task claim in SQL)**

```sql
-- Read the task and its version, then attempt to claim it atomically.
UPDATE tasks
SET    owner = :robot_id,
       status = 'claimed',
       version = version + 1
WHERE  id = :task_id
  AND  version = :seen_version
  AND  status = 'pending';
-- If 0 rows were affected, another robot won the race: re-read and pick another task.
```

The `WHERE` clause turns check-then-act into a single atomic statement. Losing the race is reported explicitly instead of silently corrupting state.

---

### Comparison of the Three Hazards

| Aspect | Race Condition | Deadlock | Livelock |
| --- | --- | --- | --- |
| Threads blocked? | No | Yes, permanently | No |
| CPU usage of affected threads | Normal | Near zero | High |
| Symptom | Wrong, inconsistent, or intermittent results | System hangs | System busy but no useful output |
| Cause | Missing or incorrect synchronization | Circular wait for resources | Symmetric reactions to contention |
| Reproducibility | Intermittent | Often intermittent, deterministic once the cycle forms | Intermittent, depends on timing symmetry |
| Primary fix | Atomicity, ordering, ownership | Lock ordering, timeouts, atomic acquisition | Randomization, priorities, bounded retries |
| Typical detector | TSan, Helgrind, Go race detector | Thread dumps, lockdep, wait-for graph | Progress counters, watchdogs |

---

### Diagnostic Workflow

```mermaid
flowchart TD
    A[System stalls or misbehaves] --> B{CPU usage of affected threads}
    B -->|Near zero, threads blocked| C{Thread dump shows cyclic lock wait}
    B -->|High, but no useful output| D[Suspect livelock]
    B -->|Normal, but output is wrong or inconsistent| E[Suspect race condition]
    C -->|Yes| F[Deadlock: fix lock ordering and add timeouts]
    C -->|No| G[Suspect starvation, lost wakeup, or blocked I/O]
    D --> H[Add progress counters, add jitter or priority tie-breaking]
    E --> I[Run ThreadSanitizer, then add synchronization or redesign ownership]
```

---

### Testing Concurrent Code

1. **Sanitizers in CI**: run the unit and integration test suites under ThreadSanitizer on every commit.
2. **Stress and repetition**: run concurrent tests thousands of times, on different core counts and under CPU load.
3. **Schedule perturbation**: inject random delays or yields at synchronization points to widen race windows.

```python
import random, time

def chaos_point(probability=0.3, max_delay=0.002):
    """Call between steps of a critical operation in test builds only."""
    if random.random() < probability:
        time.sleep(random.uniform(0, max_delay))
```

4. **Forced interleavings**: use barriers to start threads simultaneously.

```python
import threading

barrier = threading.Barrier(2)

def contender(name, gripper, results):
    barrier.wait()                       # both threads release at the same moment
    results[name] = gripper.try_claim(name)
```

5. **Invariant assertions**: assert that at most one owner exists, that totals are conserved, and that states are valid, so silent corruption becomes a loud failure.
6. **Model checking**: formal tools such as TLA+ or SPIN explore all interleavings of an abstract model, which is valuable for protocols like resource arbitration and leader election.
7. **Hardware-in-the-loop soak tests**: long-duration runs on real hardware expose timing-dependent failures that simulation can miss.

---

### Design Guidelines and Checklist

- Prefer **message passing and single ownership** over shared mutable state.
- Keep critical sections **short**, and never perform blocking I/O, service calls, or user callbacks while holding a lock.
- Define and document a **global lock order**. Use `std::scoped_lock` (or equivalent) when several locks are needed at once.
- Use **timeouts** on every blocking acquire in production code, and handle the failure path explicitly.
- Protect **invariants**, not just variables: if two fields must change together, guard them with the same lock.
- Use **predicate loops** with condition variables.
- Add **randomized backoff** and **bounded retries** to every retry loop.
- Use **priority-inheritance mutexes** in real-time control paths that share locks between tasks of different priority.
- Add **watchdogs and progress counters** so that hangs and livelocks are detected and lead to a safe state.
- Run **sanitizers, stress tests, and fault injection** as part of routine testing. Treat intermittent failures as real bugs, not flaky tests.
- For distributed resources, use **leases with fencing tokens** and **optimistic concurrency** instead of assuming locks are never lost.

**Conclusion**

Race conditions, deadlocks, and livelocks are three faces of the same underlying problem: coordinating concurrent actors that share resources. Races produce silently wrong behavior, deadlocks produce silent stillness, and livelocks produce busy futility. In robotics and automation, where software commands physical actuators, each can translate into damaged hardware or unsafe motion, which makes design-time prevention (ownership, ordering, atomicity, backoff, bounded waiting) the primary defense. Tooling and testing are a safety net rather than a guarantee.

**Next Steps**

- Instrument an existing multi-threaded component with ThreadSanitizer and review every reported race.
- Audit all code paths that acquire more than one lock and document a lock hierarchy.
- Review retry and backoff logic for symmetry and for bounds.

**Related Topics**

- Memory models and atomic ordering (sequential consistency, acquire/release, relaxed)
- Lock-free and wait-free data structures, and safe memory reclamation
- Actor model and message-passing architectures
- Real-time scheduling (rate-monotonic, earliest-deadline-first) and priority protocols
- ROS 2 executors, callback groups, and quality-of-service settings
- Consensus protocols (Raft, Paxos) and leader election
- Distributed locks, leases, and fencing tokens
- Transactions, isolation levels, and optimistic vs. pessimistic concurrency control
- Formal verification with TLA+ and model checking with SPIN
- Fault tolerance, watchdogs, and safe-state design in robotic systems
## Threading, Multiprocessing, and the Global Interpreter Lock


### Overview

**Concurrency** is structuring a program so that several activities make progress during overlapping time periods. **Parallelism** is executing several computations at the same instant on different CPU cores. Python offers three main models: **threads** (`threading`), **processes** (`multiprocessing`, `concurrent.futures.ProcessPoolExecutor`), and **cooperative tasks** (`asyncio`). The choice is dominated by one implementation detail of the standard CPython interpreter: the **Global Interpreter Lock (GIL)**.

The **GIL** is a mutex inside a CPython interpreter that allows only one thread at a time to execute Python bytecode. It exists because CPython's memory management (reference counting) and many internal data structures are not safe for unsynchronized concurrent modification. The GIL simplifies the interpreter and C extension writing, and it makes single-threaded code fast, but it prevents pure-Python threads from running in parallel on multiple cores.

In robotics and automation, this matters daily. Sensor drivers block on I/O, vision code is CPU heavy, control loops have timing demands, ROS 2 delivers callbacks on executor threads, and machine-learning inference may run on a GPU while Python orchestrates. Knowing which tool fits which workload prevents stalled pipelines, missed deadlines, and subtle data races.

**Key Points**

- Threads share memory and are cheap, but in standard CPython they do not speed up CPU-bound pure-Python code. They do help I/O-bound work, because the GIL is released while a thread blocks on I/O.
- Processes have separate memory and separate GILs, so they give true parallelism for CPU-bound Python, at the cost of serialization (pickling) and start-up overhead.
- Many native libraries (NumPy, OpenCV, SciPy, PyTorch, `hashlib`, `zlib`) release the GIL during heavy computation, so threads can run those parts in parallel. This is library and function dependent.
- Recent CPython versions offer an optional **free-threaded build** (PEP 703) with no GIL. Its status, performance, and ecosystem compatibility depend on the version (introduced as experimental in 3.13, with support maturing in later releases), so verify against your interpreter and dependencies.
- CPython is not a hard real-time runtime. Neither threads nor processes provide deadline guarantees, so safety-critical loops belong in compiled code or on a real-time controller.
- Behavior described here targets CPython 3.10 or newer unless stated, and details vary by version, platform, and interpreter implementation.

### How the GIL Works

```mermaid
sequenceDiagram
    participant T1 as Thread 1 (CPU-bound Python)
    participant G as GIL
    participant T2 as Thread 2 (waiting to run)
    participant T3 as Thread 3 (blocking I/O)
    T1->>G: acquire
    Note over T1: executes bytecode
    T2->>G: request (waits)
    Note over T1,G: after switch interval (default 5 ms) the interpreter is asked to drop the GIL
    T1->>G: release at a safe point
    G->>T2: grant
    T3->>G: release before blocking read()
    Note over T3: OS handles I/O without holding the GIL
    T3->>G: reacquire when the read returns
```

Key mechanics:

- A thread must hold the GIL to run Python bytecode or call most of the C API.
- A running thread is asked to release the GIL after the **switch interval**, 5 ms by default (`sys.getswitchinterval()` and `sys.setswitchinterval()`), or sooner if it performs a blocking operation. The switch happens at a bytecode boundary, so a single long native call that does not release the GIL blocks all other threads for its duration.
- Blocking system calls (socket reads, `time.sleep`, file I/O, `select`) release the GIL before blocking and reacquire it afterward.
- Well-written C extensions release the GIL around long computations (`Py_BEGIN_ALLOW_THREADS` in C, `py::gil_scoped_release` in pybind11, `nb::gil_scoped_release` in nanobind, `nogil` in Cython).
- The GIL protects **interpreter internals**, not your program logic. A compound operation such as `counter += 1` compiles to several bytecodes, and a thread switch can occur between them, so races on shared state are still possible.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 660 250" width="660" height="250" font-family="monospace" font-size="12">
<text x="330" y="20" text-anchor="middle" font-weight="bold">GIL Timeline for Two CPU-bound Threads (svg_diagram)</text>
<text x="20" y="72">Thread A</text>
<text x="20" y="122">Thread B</text>
<text x="20" y="172">Wall clock</text>
<rect x="110" y="55" width="80" height="24" fill="#dbeafe" stroke="#1e40af" />
<rect x="270" y="55" width="80" height="24" fill="#dbeafe" stroke="#1e40af" />
<rect x="430" y="55" width="80" height="24" fill="#dbeafe" stroke="#1e40af" />
<rect x="190" y="105" width="80" height="24" fill="#dcfce7" stroke="#166534" />
<rect x="350" y="105" width="80" height="24" fill="#dcfce7" stroke="#166534" />
<rect x="510" y="105" width="80" height="24" fill="#dcfce7" stroke="#166534" />
<line x1="110" y1="160" x2="600" y2="160" stroke="#111" />
<text x="110" y="185">only one thread holds the GIL at any instant</text>
<text x="110" y="205">total time is about the same as running A then B serially</text>
<text x="110" y="225">(plus switching overhead)</text>
</svg>

### Choosing a Concurrency Model

```mermaid
flowchart TD
    Q{What is the bottleneck?}
    Q -->|Waiting on I/O: serial, sockets, files, subprocesses| IO{Many concurrent waits, async-capable libraries?}
    IO -->|Yes| AS[asyncio]
    IO -->|No: blocking SDKs, callbacks from driver threads| TH[threading / ThreadPoolExecutor]
    Q -->|CPU-bound pure Python| PR[multiprocessing / ProcessPoolExecutor]
    Q -->|CPU-bound in NumPy / OpenCV / native code that releases GIL| TN[Threads can scale; verify with a profiler]
    Q -->|Need isolation from crashes or memory leaks| PR
    Q -->|Hard real-time deadlines| RT[C++ or RTOS; Python only supervises]
    Q -->|Free-threaded CPython available and dependencies support it| FT[Threads may scale; test thoroughly]
```

| Aspect | `threading` | `multiprocessing` | `asyncio` |
| --- | --- | --- | --- |
| Unit | OS thread | OS process | Task on one thread |
| Parallel Python bytecode | No (standard CPython) | Yes | No |
| Memory | Shared | Separate (explicit sharing) | Shared |
| Start-up cost | Low (order of tens to hundreds of microseconds) | High (interpreter start or fork) | Very low |
| Switching | Preemptive (unpredictable points) | Preemptive by the OS | Cooperative (`await` points) |
| Communication | Direct objects, `queue.Queue` | Pickled messages, pipes, shared memory | Direct objects, `asyncio.Queue` |
| Main hazards | Races, deadlocks, GIL contention | Serialization cost, zombie processes, spawn semantics | Blocking the loop |
| Failure isolation | A crash or memory corruption affects the whole process | A crash is contained to one process | Same process |
| Best for | Blocking I/O, driver callbacks, background workers | CPU-bound Python, fault isolation | Many I/O waits |

### Threading

#### Creating and joining threads

```python
import threading
import time

def sample_sensor(name: str, period: float, stop: threading.Event) -> None:
    while not stop.is_set():
        # read hardware here (blocking I/O releases the GIL)
        print(f"{name}: sample")
        stop.wait(period)               # interruptible sleep; returns early if stop is set

stop = threading.Event()
threads = [
    threading.Thread(target=sample_sensor, args=("imu", 0.01, stop), name="imu", daemon=False),
    threading.Thread(target=sample_sensor, args=("gps", 0.1, stop), name="gps", daemon=False),
]
for t in threads:
    t.start()
time.sleep(0.3)
stop.set()                               # cooperative shutdown request
for t in threads:
    t.join(timeout=2.0)
```

**Key Points**

- Python threads cannot be forcibly killed. Use a `threading.Event` (or a sentinel in a queue) so that a thread exits cooperatively.
- **Daemon threads** are terminated abruptly when the interpreter exits, and their `finally` blocks may not run. Use them only for work whose loss is harmless. Prefer non-daemon threads with an explicit stop and `join`.
- `threading.Thread` subclasses and `target=` functions both work. Prefer `target=` plus explicit arguments for clarity.
- An unhandled exception in a thread prints a traceback and ends only that thread. Install `threading.excepthook` to log or escalate it, otherwise the rest of the program continues silently.

```python
import threading, logging

def _hook(args: threading.ExceptHookArgs) -> None:
    logging.critical("thread %s crashed", args.thread.name if args.thread else "?",
                     exc_info=(args.exc_type, args.exc_value, args.exc_traceback))

threading.excepthook = _hook
```

#### Thread pools

```python
from concurrent.futures import ThreadPoolExecutor, as_completed

def fetch_status(host: str) -> tuple[str, bool]:
    ...                                   # blocking network call
    return host, True

hosts = ["arm1.local", "arm2.local", "agv1.local"]
with ThreadPoolExecutor(max_workers=8, thread_name_prefix="probe") as pool:
    futures = {pool.submit(fetch_status, h): h for h in hosts}
    for fut in as_completed(futures, timeout=5.0):
        host = futures[fut]
        try:
            print(host, fut.result())
        except Exception as exc:          # exceptions are re-raised by result()
            print(host, "failed:", exc)
```

`ThreadPoolExecutor` returns `Future` objects, propagates exceptions through `result()`, and shuts down cleanly when the `with` block exits. Its default worker count is `min(32, os.cpu_count() + 4)` in modern versions (a value tuned for I/O work).

#### Shared state and races

```python
import threading

counter = 0

def unsafe(n: int) -> None:
    global counter
    for _ in range(n):
        counter += 1            # read, add, write: NOT atomic

lock = threading.Lock()
safe_counter = 0

def safe(n: int) -> None:
    global safe_counter
    for _ in range(n):
        with lock:
            safe_counter += 1
```

Run `unsafe` from several threads and the final total can be lower than expected (the exact behavior varies with the version and timing). Some single operations (`list.append`, `dict[key] = value`) are effectively atomic in standard CPython, but that is an implementation detail. In free-threaded builds, the interpreter uses finer-grained locking, and relying on incidental atomicity is riskier. Protect compound operations explicitly.

#### Synchronization primitives

| Primitive | Purpose |
| --- | --- |
| `Lock` | Mutual exclusion. Not reentrant |
| `RLock` | Reentrant lock (the owning thread may reacquire it) |
| `Condition` | Wait for a state change; pairs a lock with `wait` and `notify` |
| `Semaphore` / `BoundedSemaphore` | Limit concurrent access to N |
| `Event` | Boolean flag for signaling (`set`, `clear`, `wait`) |
| `Barrier` | Rendezvous of N threads |
| `Timer` | Run a function after a delay in a new thread |
| `queue.Queue`, `LifoQueue`, `PriorityQueue` | Thread-safe channels with blocking `get` and `put` |
| `queue.SimpleQueue` | Unbounded, reentrant-safe FIFO for simple cases |

```python
import queue, threading

def worker(q: "queue.Queue[bytes | None]") -> None:
    while (item := q.get()) is not None:
        try:
            process(item)
        finally:
            q.task_done()
    q.task_done()

q: "queue.Queue[bytes | None]" = queue.Queue(maxsize=64)     # bounded: back-pressure
t = threading.Thread(target=worker, args=(q,))
t.start()
for frame in frames:
    q.put(frame)                     # blocks when full
q.put(None)                          # sentinel
q.join()                             # wait until all items are processed
t.join()
```

**Prefer message passing to shared mutable state**: threads communicate through queues, and each mutable object is owned by exactly one thread at a time. This removes most locking.

#### Deadlocks and lock discipline

```python
lock_a, lock_b = threading.Lock(), threading.Lock()

def t1():
    with lock_a:
        with lock_b: ...           # order A then B

def t2():
    with lock_b:
        with lock_a: ...           # order B then A -> potential deadlock
```

Rules:

1. Always acquire multiple locks in one **global order**.
2. Hold locks for the shortest time, and never call unknown code (callbacks, I/O) while holding a lock.
3. Use `with lock:` instead of manual `acquire` and `release`, so exceptions release the lock.
4. Use timeouts (`lock.acquire(timeout=...)`) in supervisory code to detect stalls and log them.
5. Prefer higher-level constructs (queues, executors) over hand-rolled locking.

#### Thread-local data

```python
import threading
local = threading.local()

def handler():
    local.session = open_session()     # each thread sees its own attribute value
```

`contextvars.ContextVar` is the modern alternative that also works with `asyncio` tasks.

#### Robotics pattern: latest-value snapshot

Control and planning threads often need the most recent sensor sample rather than a history. Guard a single slot:

```python
from dataclasses import dataclass
import threading
import time

@dataclass(frozen=True, slots=True)
class ImuSample:
    stamp: float
    accel: tuple[float, float, float]

class LatestValue:
    def __init__(self) -> None:
        self._lock = threading.Lock()
        self._value: ImuSample | None = None

    def publish(self, v: ImuSample) -> None:      # writer thread
        with self._lock:
            self._value = v                        # immutable object: readers can keep it safely

    def get(self) -> ImuSample | None:            # reader threads
        with self._lock:
            return self._value

latest = LatestValue()
latest.publish(ImuSample(time.monotonic(), (0.0, 0.0, 9.81)))
```

Using immutable (frozen) messages means readers never see a half-updated object, and the lock is held only for a pointer swap.

### Multiprocessing

#### Processes and start methods

```python
import multiprocessing as mp

def crunch(n: int) -> int:
    return sum(i * i for i in range(n))

if __name__ == "__main__":                 # REQUIRED for spawn-based platforms
    mp.set_start_method("spawn")           # explicit choice; see table below
    p = mp.Process(target=crunch, args=(10**7,), name="crunch")
    p.start()
    p.join()
    print(p.exitcode)
```

| Start method | Behavior | Notes |
| --- | --- | --- |
| `fork` | Child is a copy of the parent (copy-on-write) | Fast. Default on Linux before 3.14. Unsafe if the parent has threads, locks held, or initialized GPU and native libraries. Not available on Windows |
| `spawn` | Starts a fresh interpreter and imports the main module | Default on Windows and macOS. Safest, slower. Requires importable functions and `if __name__ == "__main__":` guard |
| `forkserver` | A server process forks children on request | Safer than `fork` with threads. Available on Unix. Became the default on Linux in 3.14 |

Defaults have changed between Python versions, so set the start method explicitly in applications. **Never combine `fork` with threads, CUDA, or ROS 2 contexts** in the parent, because locks and native state are copied in an inconsistent condition, which can cause hangs or crashes.

#### Process pools

```python
from concurrent.futures import ProcessPoolExecutor
import numpy as np

def energy(chunk: np.ndarray) -> float:
    return float(np.sum(chunk.astype(np.float64) ** 2))

if __name__ == "__main__":
    data = np.random.default_rng(0).normal(size=(8_000_000,))
    chunks = np.array_split(data, 8)                        # data is pickled to workers
    with ProcessPoolExecutor(max_workers=4) as pool:
        total = sum(pool.map(energy, chunks))
    print(total)
```

- `ProcessPoolExecutor` (in `concurrent.futures`) and `multiprocessing.Pool` both provide pools. The executor API returns `Future` objects and integrates with `as_completed`, and is generally preferred for new code.
- Arguments and results must be **picklable**. Lambdas, locally defined functions, open file handles, sockets, and many hardware handles are not.
- Batch work into chunks. Sending millions of tiny tasks makes serialization overhead dominate.
- A worker that dies abruptly (segfault, OOM kill) causes `BrokenProcessPool`. Design for restarts, and catch it in supervisory code.
- `max_tasks_per_child` (3.11+) recycles workers, which limits leaks from native libraries.

#### Inter-process communication

| Mechanism | Description | Trade-offs |
| --- | --- | --- |
| `mp.Queue`, `mp.SimpleQueue` | Pickled objects through a pipe with a feeder thread | Convenient. Overhead per message. Unbounded by default, so set `maxsize` |
| `mp.Pipe` | Two-ended connection | Lower overhead for two endpoints |
| `mp.Manager` | Server process holding shared `dict`, `list`, and so on | Flexible and slow (every access is an IPC round trip) |
| `mp.Value`, `mp.Array` | Shared C types in shared memory | Fast, primitive types only, need locks |
| `multiprocessing.shared_memory.SharedMemory` | Named shared memory block (3.8+) | Zero-copy for large arrays. You manage layout, synchronization, and cleanup |
| Memory-mapped files (`mmap`) | File-backed shared region | Persistent option, manual layout |
| Sockets, ZeroMQ, ROS 2 topics, gRPC | Network-style messaging | Decoupled, works across machines and languages |

**Zero-copy sharing of large arrays (camera frames, point clouds):**

```python
import numpy as np
from multiprocessing import Process, shared_memory

SHAPE, DTYPE = (480, 640, 3), np.uint8

def consumer(name: str) -> None:
    shm = shared_memory.SharedMemory(name=name)
    frame = np.ndarray(SHAPE, dtype=DTYPE, buffer=shm.buf)     # view onto shared memory, no copy
    print("mean pixel:", frame.mean())
    del frame                                                  # drop views before close()
    shm.close()

if __name__ == "__main__":
    nbytes = int(np.prod(SHAPE)) * np.dtype(DTYPE).itemsize
    shm = shared_memory.SharedMemory(create=True, size=nbytes)
    try:
        frame = np.ndarray(SHAPE, dtype=DTYPE, buffer=shm.buf)
        frame[:] = 127                                          # producer writes into shared memory
        p = Process(target=consumer, args=(shm.name,))
        p.start()
        p.join()
        del frame
    finally:
        shm.close()
        shm.unlink()                                            # exactly one owner unlinks
```

Synchronization is your responsibility. Use a lock, a sequence counter with double buffering, or a ring buffer with indices, so that a reader never consumes a frame while it is being written. Leaked shared-memory segments can persist after crashes (on Linux, under `/dev/shm`), so unlink in a `finally` block.

#### Supervising worker processes

```python
import multiprocessing as mp
import time

def vision_worker(stop: "mp.synchronize.Event", out: "mp.Queue") -> None:
    while not stop.is_set():
        out.put(("detections", []))          # run inference, send results
        time.sleep(0.05)

if __name__ == "__main__":
    ctx = mp.get_context("spawn")
    stop, out = ctx.Event(), ctx.Queue(maxsize=32)
    proc = ctx.Process(target=vision_worker, args=(stop, out), daemon=True)
    proc.start()
    try:
        while True:
            if not proc.is_alive():                   # restart policy on crash
                proc = ctx.Process(target=vision_worker, args=(stop, out), daemon=True)
                proc.start()
            try:
                print(out.get(timeout=0.5))
            except Exception:
                pass
    except KeyboardInterrupt:
        stop.set()
        proc.join(timeout=2)
        if proc.is_alive():
            proc.terminate()                          # SIGTERM; last resort
```

Process isolation gives fault containment: a crash in a native perception library can be detected and the worker restarted without taking down the supervisor, unlike a crash in a thread.

### Working Around the GIL

1. **Vectorize** with NumPy and other compiled libraries, so the loop runs in native code that often releases the GIL.
2. **Use threads for I/O and for GIL-releasing native calls**, and confirm parallel scaling with a profiler rather than assuming it.
3. **Use processes for CPU-bound pure Python** and for isolation.
4. **Write extensions that release the GIL**. In pybind11 or nanobind, wrap long C++ calls in a scoped GIL release, and never touch Python objects while it is released.
5. **Compile hot loops** with Numba (`@njit(nogil=True)`), Cython (`with nogil:`), or Rust and C++ extensions.
6. **Consider sub-interpreters** (`concurrent.interpreters` and `InterpreterPoolExecutor` in Python 3.14) that give each interpreter its own GIL within one process. The feature is new, so check library compatibility and status for your version.
7. **Consider free-threaded builds** (`python3.13t` and later, if provided by your distribution) where the GIL is disabled. Check that every native dependency supports it, because importing an extension that does not declare support can re-enable the GIL at runtime. Single-thread performance and memory overhead differ from the standard build, so benchmark.

```python
import sys
print(sys.version)
print(getattr(sys, "_is_gil_enabled", lambda: True)())    # 3.13+: False in a free-threaded run with the GIL off
```

```python
# Measuring whether threads help a given workload (behavior depends on hardware, versions, library)
import time
from concurrent.futures import ThreadPoolExecutor, ProcessPoolExecutor

def cpu_py(n: int) -> int:                  # pure Python: threads will not speed this up
    s = 0
    for i in range(n):
        s += i * i
    return s

def bench(executor_cls, jobs: int = 4, n: int = 3_000_000) -> float:
    t0 = time.perf_counter()
    with executor_cls(max_workers=jobs) as ex:
        list(ex.map(cpu_py, [n] * jobs))
    return time.perf_counter() - t0

if __name__ == "__main__":
    print("serial :", bench(ThreadPoolExecutor, jobs=1, n=12_000_000))
    print("threads:", bench(ThreadPoolExecutor))
    print("procs  :", bench(ProcessPoolExecutor))
```

**Typical outcome** (illustrative, not measured on your machine): threads take about as long as serial execution on a standard GIL build, and processes finish close to serial time divided by the number of cores, minus start-up and serialization overhead. Run the benchmark on your target hardware and interpreter.

### Amdahl's Law and Expected Speedup

For a task in which a fraction $p$ of the work can be parallelized across $N$ workers, the ideal speedup is:

$$S(N) = \frac{1}{(1 - p) + \dfrac{p}{N}}$$

Even with $p = 0.9$ and $N = 8$, $S \approx 4.7$. Serial parts (data loading, pickling, result aggregation) and coordination costs limit gains, and with the GIL the "parallelizable" fraction of pure-Python thread work is effectively zero. Estimate $p$ from profiling, and account for overheads that grow with $N$.

### Signals, Shutdown, and Lifecycle

- **Signal handlers run only in the main thread** of the main interpreter. Use the main thread to catch `SIGINT` and `SIGTERM`, set a stop event, and then join workers.
- `KeyboardInterrupt` is delivered to the main thread, and worker processes started with the `fork` method inherit the signal disposition, so `Ctrl+C` can hit both parent and children. Workers often ignore `SIGINT` (`signal.signal(signal.SIGINT, signal.SIG_IGN)`) and rely on a stop event from the parent.
- Order of shutdown: stop producers, signal workers, drain queues, join threads and processes with timeouts, then release shared resources (shared memory, hardware handles).
- For actuators, always drive the hardware to a safe state in a `finally` block on every exit path, and add an **independent hardware or firmware watchdog**, since a deadlocked or crashed Python process cannot stop itself.

```python
import signal, threading

stop = threading.Event()

def on_signal(signum, frame):
    stop.set()

signal.signal(signal.SIGINT, on_signal)
signal.signal(signal.SIGTERM, on_signal)
```

### Timing and Real-Time Considerations

- Python threads are ordinary OS threads, so on Linux you can raise their scheduling priority with `os.sched_setscheduler` (for example `SCHED_FIFO`, requires privileges) and pin them with `os.sched_setaffinity`. This lowers OS-level scheduling latency but does not remove GIL waits, garbage collection pauses, or allocator latency.
- Jitter sources in Python: waiting for the GIL, the cyclic garbage collector (`gc.freeze()`, `gc.disable()` plus manual collection at safe points are tuning options), memory allocation, and other threads' long native calls.
- For periodic loops, schedule against an absolute monotonic clock to prevent drift:

```python
import time

def periodic(period: float, step, stop: "threading.Event") -> None:
    next_t = time.monotonic()
    while not stop.is_set():
        next_t += period
        step()
        delay = next_t - time.monotonic()
        if delay > 0:
            stop.wait(delay)
        else:
            next_t = time.monotonic()          # overran: resynchronize
```

- Loop jitter $J_n = (t_{n+1} - t_n) - T$ should be measured on the target hardware under load, and worst-case values (not averages) determine suitability.
- Keep hard real-time control (kHz-rate torque loops) in C++, on a microcontroller, or in a real-time-capable framework. Use Python threads or processes for supervision, planning, logging, and communication.

### ROS 2 and Vendor SDK Integration

- `rclpy` executors (`SingleThreadedExecutor`, `MultiThreadedExecutor`) dispatch callbacks onto threads. Callback groups (`MutuallyExclusiveCallbackGroup`, `ReentrantCallbackGroup`) decide which callbacks may run concurrently. Shared node state touched by concurrently runnable callbacks needs locks.
- Under the GIL, a `MultiThreadedExecutor` runs Python callbacks one at a time except where they block or call GIL-releasing native code, so it improves latency for blocking callbacks more than throughput for compute-heavy ones. For CPU-heavy callbacks, hand work to a process pool or a native library.
- Vendor SDK callbacks often arrive on SDK-owned threads. Copy data into a queue or a latest-value slot and return quickly, and never block or run long computations inside such a callback.
- Do not create a `fork` child after `rclpy.init()` or after initializing CUDA, camera SDKs, or other native contexts. Start worker processes first, or use `spawn` or `forkserver`.

### Worked Example: Multi-Process Perception Pipeline with Threaded I/O

Architecture: a **capture thread** reads frames (blocking I/O), a **shared-memory ring** passes frames to a **CPU-heavy worker process** that runs detection, and a **result queue** returns detections to a **supervisor thread** that publishes them. A stop event coordinates shutdown.

```mermaid
flowchart LR
    CAM[Camera driver: blocking read] --> CAP[Capture thread]
    CAP -->|frame index| RING[(Shared memory ring buffer)]
    CAP -->|index message| Q1[mp.Queue: work]
    Q1 --> W[Worker process: detection]
    RING --> W
    W --> Q2[mp.Queue: results]
    Q2 --> SUP[Supervisor thread: publish / log]
    SUP --> OUT[Robot behavior layer]
    STOP((Stop event)) -.-> CAP
    STOP -.-> W
    STOP -.-> SUP
```

```python
from __future__ import annotations

import multiprocessing as mp
import queue
import threading
import time
from multiprocessing import shared_memory

import numpy as np

H, W, C, SLOTS = 240, 320, 3, 4
FRAME_BYTES = H * W * C

def detection_worker(shm_name: str, work: "mp.Queue", results: "mp.Queue", stop) -> None:
    import signal
    signal.signal(signal.SIGINT, signal.SIG_IGN)               # parent coordinates shutdown
    shm = shared_memory.SharedMemory(name=shm_name)
    ring = np.ndarray((SLOTS, H, W, C), dtype=np.uint8, buffer=shm.buf)
    try:
        while not stop.is_set():
            try:
                slot, seq = work.get(timeout=0.2)
            except queue.Empty:
                continue
            frame = ring[slot]
            score = float(frame.mean())                        # stand-in for CPU-heavy inference
            results.put((seq, score))
    finally:
        del ring
        shm.close()

class Pipeline:
    def __init__(self) -> None:
        ctx = mp.get_context("spawn")
        self._stop_mp = ctx.Event()
        self._stop_th = threading.Event()
        self._work = ctx.Queue(maxsize=SLOTS)                  # bounded: at most SLOTS frames in flight
        self._results = ctx.Queue(maxsize=64)
        self._shm = shared_memory.SharedMemory(create=True, size=SLOTS * FRAME_BYTES)
        self._ring = np.ndarray((SLOTS, H, W, C), dtype=np.uint8, buffer=self._shm.buf)
        self._proc = ctx.Process(
            target=detection_worker,
            args=(self._shm.name, self._work, self._results, self._stop_mp),
            name="detector",
        )
        self._threads = [
            threading.Thread(target=self._capture, name="capture"),
            threading.Thread(target=self._supervise, name="supervisor"),
        ]
        self.dropped = 0

    def _capture(self) -> None:
        seq = 0
        rng = np.random.default_rng(0)
        while not self._stop_th.is_set():
            slot = seq % SLOTS
            self._ring[slot] = rng.integers(0, 255, size=(H, W, C), dtype=np.uint8)   # fake camera read
            try:
                self._work.put_nowait((slot, seq))
            except queue.Full:
                self.dropped += 1                              # policy: drop new frame when the worker is behind
            seq += 1
            self._stop_th.wait(0.03)

    def _supervise(self) -> None:
        while not self._stop_th.is_set():
            if not self._proc.is_alive():
                print("detector died: restart or escalate here")
                return
            try:
                seq, score = self._results.get(timeout=0.2)
                print(f"frame {seq}: score {score:.1f}")
            except queue.Empty:
                pass

    def run(self, seconds: float) -> None:
        self._proc.start()
        for t in self._threads:
            t.start()
        try:
            time.sleep(seconds)
        finally:
            self.shutdown()

    def shutdown(self) -> None:
        self._stop_th.set()
        self._stop_mp.set()
        for t in self._threads:
            t.join(timeout=2.0)
        self._proc.join(timeout=2.0)
        if self._proc.is_alive():
            self._proc.terminate()
        del self._ring
        self._shm.close()
        self._shm.unlink()
        print("dropped frames:", self.dropped)

if __name__ == "__main__":
    Pipeline().run(1.0)
```

Design notes:

- The capture thread does blocking I/O, which is well suited to a thread. The detector is CPU heavy and runs in its own process with its own GIL.
- Frames travel through shared memory, and only small `(slot, seq)` messages cross the queue, avoiding pickling large arrays.
- A slot could be overwritten while the worker still reads it if the producer laps the consumer. The bounded work queue (size equal to the number of slots) limits frames in flight, but a production design should track slot ownership explicitly (per-slot state flags or a semaphore) so that a slot is never reused before release.
- Queues are bounded, and the drop policy is explicit. Shutdown is coordinated through events, and shared memory is unlinked in one place.
- The `spawn` start method avoids inheriting thread state, and the worker ignores `SIGINT` so that the parent controls termination.

### Debugging and Profiling

- **Dump thread stacks:** `faulthandler.dump_traceback_later(timeout, repeat=True)` and `faulthandler.register(signal.SIGUSR1)` print all thread tracebacks when a hang occurs. `py-spy dump --pid <pid>` inspects a running process without modifying it.
- **Profile contention:** `py-spy record --threads --gil` shows which threads hold the GIL. `perf`, `scalene`, and `cProfile` (per-thread profiling needs care) help locate hot spots.
- **Detect races:** stress tests with many threads and `sys.setswitchinterval(1e-6)` increase the chance that latent races appear. ThreadSanitizer is available for CPython builds compiled with it, and for native extensions.
- **Detect deadlocks:** log lock acquisition with timeouts, and give threads names (`Thread(name=...)`) so dumps are readable.
- **Log with thread and process identity:** include `%(threadName)s` and `%(processName)s` in the logging format. The `logging` module is thread-safe, and for multiple processes use a `QueueHandler` and a single listener, or write to separate files.
- **Measure, then decide:** compare serial, thread, and process variants on the target hardware with representative data before committing to an architecture.

```python
import faulthandler, signal
faulthandler.register(signal.SIGUSR1, all_threads=True)   # kill -USR1 <pid> prints every thread's stack (Unix)
```

### Design Guidance

1. **Classify the bottleneck first**: I/O wait, CPU in Python, CPU in native code, or latency requirements. The class selects the tool.
2. **Prefer processes for CPU-bound Python and for fault isolation**, threads for blocking I/O and driver callbacks, and `asyncio` for many concurrent network waits.
3. **Pass messages, avoid sharing mutable state.** Use bounded queues, immutable message objects, and single-owner data.
4. **Bound everything**: queues, pool sizes, memory, and waits (timeouts on `get`, `join`, `acquire`).
5. **Set the multiprocessing start method explicitly**, use `spawn` or `forkserver` in programs with threads or native contexts, and guard entry points with `if __name__ == "__main__":`.
6. **Design shutdown first**: stop events, join order, `finally` blocks that put hardware in a safe state, and independent hardware watchdogs.
7. **Release the GIL in your own native code** for long computations, and never touch Python objects without it.
8. **Keep hard real-time loops out of Python.** Use compiled code or a real-time controller, and let Python supervise.
9. **Log and escalate worker failures** (`threading.excepthook`, `BrokenProcessPool`, `exitcode` checks), and define restart policies.
10. **Benchmark on target hardware** and re-test when upgrading Python, especially when trying free-threaded builds or sub-interpreters.

### Common Pitfalls

1. **Expecting threads to speed up pure-Python CPU work.** On standard CPython the GIL prevents it.
2. **Unsynchronized compound updates** (`x += 1`, check-then-act on shared data), which still race despite the GIL.
3. **Missing `if __name__ == "__main__":` guard** with `spawn`, which causes recursive process creation or import errors.
4. **Using `fork` in a multi-threaded or GPU-initialized parent**, leading to deadlocks or corrupted native state.
5. **Passing unpicklable objects** (lambdas, locks, sockets, hardware handles) to worker processes.
6. **Unbounded queues** that grow without limit when a consumer is slower than a producer.
7. **Daemon threads for work that needs cleanup**, so `finally` blocks and buffered writes are lost at exit.
8. **Joining without timeouts**, turning a stuck worker into a hung program.
9. **Leaked shared memory** after crashes because `unlink()` was never reached. Unlink in `finally`, and check `/dev/shm` for stale segments.
10. **Lock-order inversions and holding locks across callbacks or I/O**, causing deadlocks.
11. **Blocking the main thread** so that signal handlers and shutdown logic do not run.
12. **Sharing a NumPy array via pickling in a loop** and paying a full copy per message. Use shared memory for large data.
13. **Assuming thread pools scale linearly** with `max_workers` when the work contends for the GIL, memory bandwidth, or a single device.
14. **Ignoring native-library thread settings.** BLAS and OpenCV maintain their own thread pools (`OMP_NUM_THREADS`, `OPENBLAS_NUM_THREADS`, `cv2.setNumThreads`), and combining them with a process pool can oversubscribe cores. Limit each worker's internal threads.
15. **Treating free-threaded Python as a drop-in upgrade.** Extension compatibility, single-thread performance, and thread-safety of your own code all need verification.

**Conclusion**

The GIL shapes every Python concurrency decision: threads share memory and excel at overlapping waiting (I/O, blocking SDK calls, native code that releases the lock), while processes deliver true multi-core parallelism and crash isolation for CPU-bound Python at the price of explicit data movement. Effective robotics software combines them deliberately: threads or `asyncio` for communication and device I/O, processes or compiled extensions for heavy computation, shared memory for large payloads, bounded queues for back-pressure, and disciplined shutdown with independent safety watchdogs. Emerging options (free-threaded CPython and per-interpreter GILs) may widen the design space, but they must be validated against your dependencies and hardware. Measure on the target system, and keep deadline-critical control outside the Python interpreter.

**Related Topics**

- PEP 703 (free-threaded CPython) and PEP 684 / PEP 734 (per-interpreter GIL and `interpreters` module)
- `asyncio` integration with threads and processes (`to_thread`, `run_in_executor`, `run_coroutine_threadsafe`)
- Writing GIL-releasing extensions with pybind11, nanobind, Cython, and Numba
- Shared-memory ring buffers, lock-free queues, and seqlock patterns in Python and C++
- `rclpy` executors, callback groups, and multi-process ROS 2 node design
- ZeroMQ, gRPC, and DDS for inter-process and cross-machine messaging
- Linux real-time tuning: `PREEMPT_RT`, CPU isolation, `sched_setaffinity`, and memory locking
- Garbage collector tuning (`gc.freeze`, generational thresholds) for latency-sensitive Python
- BLAS, OpenMP, and OpenCV thread-pool configuration to avoid oversubscription
- Debugging concurrency with `py-spy`, `faulthandler`, and ThreadSanitizer
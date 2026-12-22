## Asynchronous Programming with asyncio


### Overview

**Asynchronous programming** lets a single thread make progress on many tasks by suspending a task whenever it must wait (for a socket, a serial port, a timer, a subprocess) and running another task in the meantime. Python's standard library implements this model in **`asyncio`**: an **event loop** schedules **coroutines** (functions declared with `async def`) that yield control at `await` points.

In robotics and automation, much of the software is I/O-bound rather than CPU-bound. A supervisor process may poll several sensors, talk to a fleet manager over WebSocket, serve a REST or gRPC endpoint, read a serial device, monitor heartbeats, and write logs at the same time. `asyncio` expresses this concurrency without a thread per activity and without lock-heavy shared state.

**Key Points**

- `asyncio` provides **cooperative concurrency on one thread**. A task runs until it reaches an `await` that actually suspends, then the event loop picks another ready task. A task that never awaits blocks every other task.
- It gives **concurrency, not parallelism**. CPU-bound Python code gains nothing from `asyncio`. Use processes, native extensions, or `asyncio.to_thread` for blocking calls.
- `asyncio` is **not a hard real-time mechanism**. Scheduling latency depends on how long other tasks run between awaits, on the garbage collector, and on the operating system. Keep deadline-critical control loops in compiled code or on a real-time controller, and use `asyncio` for supervision, communication, and orchestration.
- The features below target Python 3.11 or newer unless noted (`asyncio.TaskGroup`, `asyncio.timeout`, and `except*` arrived in 3.11, and `asyncio.Runner` in 3.11). Behavior and defaults vary by version.

### Mental Model

```mermaid
flowchart TD
    subgraph LOOP[Event loop: one thread]
        RQ[Ready queue] --> RUN[Run task until next await]
        RUN --> SUSP{Awaiting what?}
        SUSP -->|I/O not ready| SEL[Selector: epoll / kqueue / IOCP]
        SUSP -->|Timer| HEAP[Timer heap]
        SUSP -->|Another task or future| WAIT[Waiters list]
        SEL -->|fd ready| RQ
        HEAP -->|deadline reached| RQ
        WAIT -->|result set| RQ
    end
    EXT[Threads / processes / signals] -. call_soon_threadsafe .-> RQ
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 660 260" width="660" height="260" font-family="monospace" font-size="12">
<text x="330" y="20" text-anchor="middle" font-weight="bold">Interleaving on One Thread (svg_diagram)</text>
<text x="20" y="62">Task A (imu)</text>
<text x="20" y="112">Task B (camera)</text>
<text x="20" y="162">Task C (network)</text>
<rect x="140" y="45" width="60" height="24" fill="#dbeafe" stroke="#1e40af" />
<rect x="380" y="45" width="60" height="24" fill="#dbeafe" stroke="#1e40af" />
<rect x="220" y="95" width="80" height="24" fill="#dcfce7" stroke="#166534" />
<rect x="500" y="95" width="80" height="24" fill="#dcfce7" stroke="#166534" />
<rect x="320" y="145" width="40" height="24" fill="#fef3c7" stroke="#92400e" />
<rect x="460" y="145" width="40" height="24" fill="#fef3c7" stroke="#92400e" />
<line x1="140" y1="200" x2="620" y2="200" stroke="#111" />
<text x="140" y="220">time: only one box executes at a time</text>
<text x="140" y="240">gaps = tasks suspended at await while I/O or timers pending</text>
</svg>

### Core Vocabulary

| Concept | Meaning |
| --- | --- |
| **Coroutine function** | Defined with `async def`. Calling it returns a coroutine object and runs nothing yet |
| **Awaitable** | Anything usable after `await`: coroutines, Tasks, Futures, and objects defining `__await__` |
| **Task** | A coroutine wrapped and scheduled on the loop (`asyncio.create_task`). It starts running soon after creation |
| **Future** | A low-level placeholder for a result that will be set later. Tasks are Futures |
| **Event loop** | The scheduler that runs tasks, callbacks, timers, and I/O readiness handlers |
| **Await point** | Where a task may suspend. Between await points the task runs uninterrupted |
| **Cancellation** | Delivered as `asyncio.CancelledError` raised at the task's current await point |
| **Structured concurrency** | Child tasks live inside a scope (`TaskGroup`) that waits for them and propagates errors |

```python
import asyncio

async def read_sensor(name: str, delay: float) -> str:
    await asyncio.sleep(delay)          # suspends, letting other tasks run
    return f"{name} done"

async def main() -> None:
    coro = read_sensor("imu", 0.1)      # a coroutine object: nothing has run
    print(type(coro).__name__)          # coroutine
    print(await coro)                   # runs it to completion here

asyncio.run(main())                     # creates a loop, runs main, closes the loop
```

**Output**

```plaintext
coroutine
imu done
```

`asyncio.run` should be called once, at the program's entry point. It creates a fresh event loop, runs the coroutine, cancels leftover tasks, shuts down async generators, and closes the loop. It cannot be called from inside a running loop (for example inside Jupyter, which already runs one; there use `await` directly at top level).

### Running Coroutines Concurrently

#### Awaiting sequentially vs concurrently

```python
import asyncio, time

async def fetch(name: str, delay: float) -> str:
    await asyncio.sleep(delay)
    return name

async def sequential() -> list[str]:
    return [await fetch("a", 0.3), await fetch("b", 0.3), await fetch("c", 0.3)]   # ~0.9 s

async def concurrent() -> list[str]:
    async with asyncio.TaskGroup() as tg:
        tasks = [tg.create_task(fetch(n, 0.3)) for n in "abc"]
    return [t.result() for t in tasks]                                              # ~0.3 s

async def main() -> None:
    for fn in (sequential, concurrent):
        t0 = time.perf_counter()
        await fn()
        print(f"{fn.__name__}: {time.perf_counter() - t0:.2f}s")

asyncio.run(main())
```

**Output** (approximate, timing varies)

```plaintext
sequential: 0.90s
concurrent: 0.30s
```

#### `TaskGroup` (structured concurrency, 3.11+)

```python
async def main() -> None:
    try:
        async with asyncio.TaskGroup() as tg:
            tg.create_task(poll_imu())
            tg.create_task(poll_camera())
            tg.create_task(heartbeat())
    except* TimeoutError as eg:              # exception groups: 3.11+
        for exc in eg.exceptions:
            log.error("timeout: %s", exc)
    except* OSError as eg:
        log.error("I/O failure: %s", eg.exceptions)
```

Semantics of `TaskGroup`:

- The `async with` block exits only after all child tasks finish.
- If any child raises an exception (other than cancellation), the group cancels the remaining children and then raises an `ExceptionGroup` containing the failures.
- If the body of the `async with` raises, the children are cancelled as well.
- Exceptions from children are never silently lost, which is a major advantage over fire-and-forget tasks.

#### `gather`, `wait`, and `as_completed`

```python
results = await asyncio.gather(fetch("a", 0.1), fetch("b", 0.2))          # ordered results
results = await asyncio.gather(*jobs, return_exceptions=True)             # exceptions returned as values

done, pending = await asyncio.wait(tasks, timeout=1.0, return_when=asyncio.FIRST_COMPLETED)

for fut in asyncio.as_completed(tasks):                                   # process results as they finish
    print(await fut)
```

| Tool | Behavior | Use when |
| --- | --- | --- |
| `TaskGroup` | Structured scope, cancels siblings on failure, raises `ExceptionGroup` | Default for related concurrent work (3.11+) |
| `gather` | Returns results in argument order. Without `return_exceptions`, the first exception propagates and the other awaitables keep running unless you cancel them | Simple fan-out where you want ordered results |
| `wait` | Returns `(done, pending)` sets, supports `FIRST_COMPLETED` and timeouts, does not cancel pending tasks | Racing tasks, custom supervision |
| `as_completed` | Yields awaitables in completion order | Handling results as they arrive |

### Tasks and Their Lifecycle

```python
async def main() -> None:
    task = asyncio.create_task(long_job(), name="long-job")   # scheduled immediately
    await asyncio.sleep(0)                                    # yield so it can start
    print(task.done(), task.cancelled())
    task.cancel()                                             # request cancellation
    try:
        await task
    except asyncio.CancelledError:
        print("cancelled")
```

**Keep a reference to every task you create.** The event loop holds only a weak reference to tasks, so a task with no other reference may be garbage collected before it finishes. Store background tasks in a set and remove them when done:

```python
background: set[asyncio.Task[None]] = set()

def spawn(coro) -> asyncio.Task[None]:
    task = asyncio.create_task(coro)
    background.add(task)
    task.add_done_callback(background.discard)
    task.add_done_callback(_log_failure)
    return task

def _log_failure(task: asyncio.Task[None]) -> None:
    if not task.cancelled() and (exc := task.exception()):
        log.error("background task failed", exc_info=exc)
```

An exception in a task that nobody awaits is reported only when the task is garbage collected ("Task exception was never retrieved"). Prefer `TaskGroup` so errors propagate deterministically.

### Timeouts and Cancellation

#### Timeouts

```python
async def read_with_deadline(dev) -> bytes:
    try:
        async with asyncio.timeout(0.5):            # 3.11+ context manager
            return await dev.read_frame()
    except TimeoutError:
        log.warning("frame read timed out")
        return b""

result = await asyncio.wait_for(dev.read_frame(), timeout=0.5)   # older style; raises TimeoutError
```

`asyncio.timeout_at(deadline)` uses an absolute loop-time deadline, and `asyncio.timeout(None)` disables the limit. Since 3.11, `asyncio.TimeoutError` is an alias of the built-in `TimeoutError`.

#### Cancellation rules

Cancellation is **cooperative**: `task.cancel()` schedules a `CancelledError` to be raised at the task's next (or current) await point.

```python
async def worker(dev) -> None:
    dev.enable()
    try:
        while True:
            await process(await dev.read())
    except asyncio.CancelledError:
        log.info("worker cancelled")
        raise                                   # ALWAYS re-raise so cancellation completes
    finally:
        await asyncio.shield(dev.disable())     # protect critical cleanup from a second cancel
```

**Key Points**

- Do not swallow `CancelledError`. Suppressing it breaks `TaskGroup`, `timeout`, and shutdown logic. `CancelledError` derives from `BaseException`, so a bare `except Exception` does not catch it, but a bare `except:` does.
- Put cleanup in `finally` blocks, and use `async with` for resources so cleanup runs on cancellation.
- `asyncio.shield(aw)` protects an inner awaitable from cancellation of the outer task, but the outer await still raises `CancelledError`, and the shielded work continues in the background. Use it sparingly and keep a reference to what you shielded.
- For a safe-stop behavior (motors off), design shutdown so that a `finally` block always commands a safe state, and do not rely only on Python cleanup for safety. A hardware watchdog should stop the actuators if the process dies or hangs.

### Synchronization Primitives

Because tasks on one loop interleave only at await points, many data races that plague threads disappear. Compound operations that span an `await` still need protection.

| Primitive | Purpose |
| --- | --- |
| `asyncio.Lock` | Mutual exclusion around a critical section that contains awaits |
| `asyncio.Event` | One-shot or resettable flag for signaling (`set`, `clear`, `wait`) |
| `asyncio.Condition` | Wait for a state change with a lock |
| `asyncio.Semaphore` / `BoundedSemaphore` | Limit concurrency (connections, in-flight requests) |
| `asyncio.Barrier` | Rendezvous of N tasks (3.11+) |
| `asyncio.Queue` / `PriorityQueue` / `LifoQueue` | Producer-consumer channels with back-pressure |

```python
serial_lock = asyncio.Lock()

async def query(port, cmd: bytes) -> bytes:
    async with serial_lock:                 # one request/response exchange at a time
        port.write(cmd)
        return await port.read_until(b"\n")
```

These primitives are **not thread-safe**. Do not use them from other threads. To communicate with a thread, use `loop.call_soon_threadsafe` or `asyncio.run_coroutine_threadsafe` (below).

### Queues and Back-Pressure

```python
import asyncio
from dataclasses import dataclass

@dataclass(frozen=True, slots=True)
class Frame:
    seq: int
    data: bytes

async def producer(q: asyncio.Queue[Frame | None], n: int) -> None:
    for i in range(n):
        await q.put(Frame(i, b"\x00" * 1024))      # suspends when the queue is full (back-pressure)
        await asyncio.sleep(0.01)
    await q.put(None)                               # sentinel: no more items

async def consumer(q: asyncio.Queue[Frame | None]) -> None:
    while (item := await q.get()) is not None:
        await asyncio.sleep(0.03)                   # slower than the producer
        q.task_done()
    q.task_done()

async def main() -> None:
    q: asyncio.Queue[Frame | None] = asyncio.Queue(maxsize=8)   # ALWAYS bound queues in long-running systems
    async with asyncio.TaskGroup() as tg:
        tg.create_task(producer(q, 100))
        tg.create_task(consumer(q))

asyncio.run(main())
```

- A bounded queue makes a fast producer wait for a slow consumer. An unbounded queue grows without limit and eventually exhausts memory.
- For sensor streams where only recent data matters, use a **latest-value** policy instead of buffering everything: drop the oldest item when full.

```python
def put_latest(q: asyncio.Queue, item) -> None:
    if q.full():
        try:
            q.get_nowait()          # discard the stale item
        except asyncio.QueueEmpty:
            pass
    q.put_nowait(item)
```

- `Queue.shutdown()` (Python 3.13+) provides a built-in way to signal termination. On older versions use sentinel values.

### Blocking Code, Threads, and Processes

**The most common `asyncio` bug is a blocking call inside a coroutine.** `time.sleep`, `requests.get`, a synchronous serial read, heavy NumPy computation, or file I/O on a slow disk freeze the entire loop, so no other task (including heartbeats) runs.

```python
import asyncio, time

async def bad() -> None:
    time.sleep(2)                  # WRONG: blocks the whole event loop for 2 s

async def good() -> None:
    await asyncio.sleep(2)         # yields to other tasks
```

Offload unavoidable blocking work:

```python
import asyncio
from concurrent.futures import ProcessPoolExecutor
import numpy as np

def blocking_read(path: str) -> bytes:
    with open(path, "rb") as f:
        return f.read()

def heavy_compute(n: int) -> float:
    a = np.random.default_rng(0).normal(size=(n, n))
    return float(np.linalg.eigvalsh(a @ a.T).max())

async def main() -> None:
    data = await asyncio.to_thread(blocking_read, "/var/log/big.bin")     # runs in the default thread pool (3.9+)

    loop = asyncio.get_running_loop()
    with ProcessPoolExecutor() as pool:
        value = await loop.run_in_executor(pool, heavy_compute, 1500)     # CPU-bound: use processes
```

| Blocking work type | Preferred offload |
| --- | --- |
| Blocking I/O in a library without async support | `asyncio.to_thread` |
| Native code that releases the GIL (many NumPy and OpenCV calls) | `asyncio.to_thread` (parallelism depends on the library) |
| Pure-Python CPU-bound work | `ProcessPoolExecutor` via `run_in_executor` |
| Subprocess | `asyncio.create_subprocess_exec` |

Data passed to a process pool must be picklable, and process start-up has a cost, so batch the work.

#### Calling into the loop from other threads

```python
import asyncio, threading

loop = asyncio.new_event_loop()

def loop_thread() -> None:
    asyncio.set_event_loop(loop)
    loop.run_forever()

threading.Thread(target=loop_thread, daemon=True).start()

# From any other thread (for example a driver callback):
fut = asyncio.run_coroutine_threadsafe(handle_message(b"..."), loop)
result = fut.result(timeout=1.0)                     # concurrent.futures.Future
loop.call_soon_threadsafe(callback, arg)             # schedule a plain callback safely
```

Never call loop methods or touch asyncio objects directly from another thread, except through `call_soon_threadsafe` and `run_coroutine_threadsafe`. Vendor SDKs and ROS 2 callbacks often deliver data on their own threads, and this is the bridge.

### Streams and Networking

```python
import asyncio

async def handle_client(reader: asyncio.StreamReader, writer: asyncio.StreamWriter) -> None:
    peer = writer.get_extra_info("peername")
    try:
        while line := await reader.readline():
            cmd = line.decode().strip()
            writer.write(f"ack {cmd}\n".encode())
            await writer.drain()                    # respect flow control
    except (ConnectionResetError, asyncio.IncompleteReadError):
        log.info("client %s dropped", peer)
    finally:
        writer.close()
        await writer.wait_closed()

async def serve() -> None:
    server = await asyncio.start_server(handle_client, "0.0.0.0", 9000)
    async with server:
        await server.serve_forever()

async def client() -> None:
    reader, writer = await asyncio.open_connection("127.0.0.1", 9000)
    writer.write(b"status\n")
    await writer.drain()
    print((await reader.readline()).decode())
    writer.close()
    await writer.wait_closed()
```

- Call `await writer.drain()` after writes to apply back-pressure. Without it a slow peer causes unbounded buffering.
- Bind servers to specific interfaces, add authentication and TLS (`ssl=` argument) for anything reachable off the robot, and set limits (`limit=` on streams, maximum message sizes) to resist oversized input.
- For HTTP and WebSocket, common third-party choices are `aiohttp`, `httpx` (async client), `websockets`, and FastAPI or Starlette (ASGI servers such as `uvicorn`).

### Subprocesses

```python
async def run_cmd(*args: str, timeout: float = 5.0) -> tuple[int, str]:
    proc = await asyncio.create_subprocess_exec(
        *args, stdout=asyncio.subprocess.PIPE, stderr=asyncio.subprocess.STDOUT
    )
    try:
        async with asyncio.timeout(timeout):
            out, _ = await proc.communicate()
    except TimeoutError:
        proc.kill()
        await proc.wait()
        raise
    return proc.returncode or 0, out.decode(errors="replace")

code, text = await run_cmd("ip", "-brief", "addr")
```

Prefer `create_subprocess_exec` with an argument list over `create_subprocess_shell`, which is vulnerable to shell injection when any part of the command comes from untrusted input.

### Async Iteration, Generators, and Context Managers

```python
from contextlib import asynccontextmanager
from collections.abc import AsyncIterator

@asynccontextmanager
async def connected(host: str, port: int):
    reader, writer = await asyncio.open_connection(host, port)
    try:
        yield reader, writer
    finally:
        writer.close()
        await writer.wait_closed()

async def telemetry(reader: asyncio.StreamReader) -> AsyncIterator[dict[str, float]]:
    while line := await reader.readline():
        yield parse(line)                         # async generator

async def main() -> None:
    async with connected("robot.local", 9000) as (r, w):
        async for sample in telemetry(r):         # async for consumes an async iterator
            if sample["battery"] < 0.1:
                break
    values = [s["x"] async for s in telemetry(r)]  # async comprehension
```

If you break out of an `async for` early, close the async generator explicitly (`await agen.aclose()` or use `contextlib.aclosing`) so its `finally` blocks run promptly instead of at garbage collection.

### Periodic Tasks and Timing

A naive `while True: work(); await asyncio.sleep(period)` drifts, because each cycle takes `period` plus the work duration. Schedule against an absolute clock instead:

```python
import asyncio, time

async def periodic(period_s: float, fn, *, name: str = "periodic") -> None:
    loop = asyncio.get_running_loop()
    next_t = loop.time()
    while True:
        next_t += period_s
        started = loop.time()
        await fn()
        work = loop.time() - started
        if work > period_s:
            log.warning("%s overran: %.1f ms > %.1f ms", name, work * 1e3, period_s * 1e3)
        delay = next_t - loop.time()
        if delay > 0:
            await asyncio.sleep(delay)
        else:
            next_t = loop.time()               # fell behind: resynchronize instead of bursting catch-up calls
```

Jitter of the resulting loop is the deviation of the actual period from the target:

$$J_n = (t_{n+1} - t_n) - T$$

- `loop.time()` is a monotonic clock, suitable for intervals. `time.time()` can jump when the wall clock is adjusted.
- Typical achievable timing on a general-purpose OS is on the order of milliseconds with occasional spikes [Inference: it depends on system load, kernel, and the other tasks sharing the loop]. Measure it on the target hardware. For loops with tight deadlines, use a real-time kernel and compiled code, and keep Python out of the loop.

### Integration with ROS 2 (`rclpy`)

`rclpy` has its own executors and callback scheduling and does not run on an `asyncio` loop by default. Common integration patterns:

1. **Run `rclpy` spinning in a thread** and bridge into `asyncio` with `loop.call_soon_threadsafe` or `run_coroutine_threadsafe`:

```python
import asyncio, threading
import rclpy
from rclpy.node import Node
from std_msgs.msg import String

class Bridge(Node):
    def __init__(self, loop: asyncio.AbstractEventLoop, queue: asyncio.Queue[str]) -> None:
        super().__init__("bridge")
        self._loop, self._queue = loop, queue
        self.create_subscription(String, "status", self._on_msg, 10)

    def _on_msg(self, msg: String) -> None:                 # runs on the rclpy executor thread
        self._loop.call_soon_threadsafe(self._queue.put_nowait, msg.data)

async def main() -> None:
    rclpy.init()
    loop = asyncio.get_running_loop()
    queue: asyncio.Queue[str] = asyncio.Queue(maxsize=100)
    node = Bridge(loop, queue)
    spin_thread = threading.Thread(target=rclpy.spin, args=(node,), daemon=True)
    spin_thread.start()
    try:
        while True:
            print("status:", await queue.get())
    finally:
        node.destroy_node()
        rclpy.shutdown()

asyncio.run(main())
```

Note that `put_nowait` on a full bounded queue raises `QueueFull` inside the loop callback, so use a latest-value helper in real code.

2. **Use `rclpy` coroutine and future support.** `rclpy` supports `async def` callbacks and awaiting service call futures in executors that handle them, and the details depend on the ROS 2 distribution and executor choice. Check the current `rclpy` documentation for your distribution before relying on it.
3. **Keep ROS 2 for robot messaging and `asyncio` for external services** (cloud connectivity, web UI, databases), separated by a thread boundary or a separate process.

### Testing Async Code

```python
# tests/test_bus.py  (requires pytest-asyncio or anyio)
import asyncio
import pytest

@pytest.mark.asyncio
async def test_timeout_is_raised():
    async def slow():
        await asyncio.sleep(1)
    with pytest.raises(TimeoutError):
        async with asyncio.timeout(0.01):
            await slow()

@pytest.mark.asyncio
async def test_queue_backpressure():
    q: asyncio.Queue[int] = asyncio.Queue(maxsize=1)
    await q.put(1)
    with pytest.raises(asyncio.QueueFull):
        q.put_nowait(2)
```

- Use `pytest-asyncio` or `anyio`'s pytest plugin to run coroutine tests. The standard library also provides `unittest.IsolatedAsyncioTestCase`.
- **Inject the clock and I/O**: pass in a sleep function or protocol-typed device so tests run without waiting real time. Alternatively, use fake-clock helpers from third-party libraries.
- Enable **debug mode** in tests and development (`asyncio.run(main(), debug=True)` or `PYTHONASYNCIODEBUG=1`), which logs slow callbacks (over `loop.slow_callback_duration`, 100 ms by default), never-awaited coroutines, and thread-safety violations. Debug mode adds overhead, so do not enable it in production.
- Test cancellation and timeout paths explicitly, since they are where cleanup bugs live.

### Worked Example: Async Supervisor for a Mobile Robot

Requirements: read an IMU over a serial link (blocking driver), accept commands over TCP, publish a heartbeat, enforce a command watchdog that stops the robot if no command arrives within 500 ms, and shut down cleanly on SIGINT or SIGTERM.

```python
from __future__ import annotations

import asyncio
import logging
import signal
from dataclasses import dataclass, field

log = logging.getLogger("supervisor")

@dataclass(slots=True)
class RobotState:
    last_cmd_time: float = 0.0
    velocity: float = 0.0
    imu: tuple[float, float, float] = (0.0, 0.0, 0.0)
    stopped: bool = True

class BlockingImu:
    """Stand-in for a vendor driver with a blocking read()."""
    def read(self) -> tuple[float, float, float]:
        import time
        time.sleep(0.01)
        return (0.0, 0.0, 9.81)

class Actuator:
    def set_velocity(self, v: float) -> None:
        log.info("velocity -> %.2f", v)

async def imu_task(state: RobotState, imu: BlockingImu) -> None:
    while True:
        state.imu = await asyncio.to_thread(imu.read)          # blocking call kept off the loop

async def watchdog_task(state: RobotState, act: Actuator, limit: float = 0.5) -> None:
    loop = asyncio.get_running_loop()
    while True:
        await asyncio.sleep(0.05)
        if not state.stopped and loop.time() - state.last_cmd_time > limit:
            log.warning("command watchdog expired: stopping")
            act.set_velocity(0.0)
            state.stopped, state.velocity = True, 0.0

async def heartbeat_task() -> None:
    n = 0
    while True:
        log.info("heartbeat %d", n)
        n += 1
        await asyncio.sleep(1.0)

def make_handler(state: RobotState, act: Actuator):
    async def handle(reader: asyncio.StreamReader, writer: asyncio.StreamWriter) -> None:
        loop = asyncio.get_running_loop()
        try:
            while line := await asyncio.wait_for(reader.readline(), timeout=5.0):
                parts = line.decode(errors="replace").split()
                if len(parts) == 2 and parts[0] == "vel":
                    try:
                        v = max(-1.0, min(1.0, float(parts[1])))    # validate and clamp untrusted input
                    except ValueError:
                        writer.write(b"err bad number\n")
                        await writer.drain()
                        continue
                    state.last_cmd_time, state.velocity, state.stopped = loop.time(), v, False
                    act.set_velocity(v)
                    writer.write(b"ok\n")
                else:
                    writer.write(b"err unknown\n")
                await writer.drain()
        except (TimeoutError, ConnectionResetError):
            pass
        finally:
            writer.close()
            await writer.wait_closed()
    return handle

async def main() -> None:
    state, act, imu = RobotState(), Actuator(), BlockingImu()
    stop = asyncio.Event()
    loop = asyncio.get_running_loop()
    for sig in (signal.SIGINT, signal.SIGTERM):
        loop.add_signal_handler(sig, stop.set)                # Unix only

    server = await asyncio.start_server(make_handler(state, act), "127.0.0.1", 9000)
    try:
        async with asyncio.TaskGroup() as tg:
            tg.create_task(imu_task(state, imu))
            tg.create_task(watchdog_task(state, act))
            tg.create_task(heartbeat_task())
            tg.create_task(server.serve_forever())
            await stop.wait()                                  # run until a signal arrives
            raise asyncio.CancelledError                       # leave the group: cancels all children
    except asyncio.CancelledError:
        pass
    finally:
        server.close()
        await server.wait_closed()
        act.set_velocity(0.0)                                  # safe state on every exit path
        log.info("shutdown complete")

if __name__ == "__main__":
    logging.basicConfig(level=logging.INFO, format="%(asctime)s %(levelname)s %(name)s: %(message)s")
    asyncio.run(main())
```

Design notes:

- The blocking IMU driver runs through `asyncio.to_thread`, so heartbeats and the watchdog keep running.
- The watchdog is an application-level safeguard. Safety-critical stopping should additionally be enforced by an independent hardware or firmware watchdog, since a hung Python process cannot stop itself.
- Input from the network is validated, clamped, and given a read timeout.
- The `TaskGroup` ensures that a crash in any child task cancels the others and surfaces the error, and the `finally` block commands a safe state.
- Raising `CancelledError` manually to leave the group is one option. A common alternative is to wrap the shutdown wait in a separate task and cancel the group's scope, or to structure `main` so that `stop.wait()` completes a coordinator task that cancels the others. Verify shutdown behavior on your Python version.

### Performance and Diagnostics

- **Keep the loop responsive:** no single callback or task step should run longer than the smallest latency you care about. Split long computations, or offload them.
- **Detect blocking:** debug mode reports slow callbacks. `loop.slow_callback_duration` sets the threshold.
- **Alternative loop implementations:** `uvloop` (third-party, Unix only) replaces the default loop with a libuv-based one and reports notable speedups for network-heavy workloads. Measure before adopting, since benefits vary by workload.
- **Limit concurrency** with `Semaphore` when fanning out to many connections or requests, to avoid exhausting file descriptors or overwhelming a peer.
- **Task overhead:** creating tens of thousands of tasks is feasible but costs memory. Use worker pools fed by a queue for very large fan-outs.
- **Eager task factory (3.12+)** can start tasks synchronously up to their first suspension to reduce overhead in some workloads. It changes ordering semantics, so test carefully.
- **Free-threaded and multi-loop designs:** to use several cores, run one event loop per process or per thread, and pass messages explicitly.
- **Introspection:** `asyncio.all_tasks()`, `task.get_stack()`, `task.print_stack()`, and (3.14) the `python -m asyncio ps` and `pstree` tools help diagnose stuck tasks. Availability depends on the version.

### Async vs Threads vs Processes

| Aspect | `asyncio` | `threading` | `multiprocessing` |
| --- | --- | --- | --- |
| Concurrency unit | Task (cheap, thousands) | OS thread | OS process |
| Parallel Python bytecode | No | No in standard CPython (GIL) | Yes |
| Scheduling | Cooperative, explicit `await` | Preemptive, unpredictable switches | Preemptive |
| Shared state hazards | Only across awaits | Any time; needs locks | Separate memory; needs IPC |
| Best for | Many I/O waits, network services, orchestration | Blocking libraries, callbacks from drivers | CPU-bound Python, isolation |
| Failure mode | One blocking call stalls everything | Races, deadlocks | Serialization cost, start-up time |

### Design Guidance

1. **Use `asyncio` for I/O-bound orchestration**, and keep hard real-time control loops out of Python.
2. **Structure work with `TaskGroup`**, so that every task has an owner, errors propagate, and shutdown cancels children.
3. **Never block the loop.** Use `await`-able APIs, `asyncio.to_thread` for blocking I/O, and process pools for CPU-bound work.
4. **Bound everything**: queue sizes, concurrency (`Semaphore`), message sizes, and timeouts on every external wait.
5. **Add a timeout to every network and device wait**, using `asyncio.timeout`, and treat timeouts as normal control flow.
6. **Handle cancellation correctly**: re-raise `CancelledError`, clean up in `finally`, and ensure that robots are put into a safe state on every exit path.
7. **Keep references to background tasks** and log their failures.
8. **Measure loop latency** in production-like conditions, and alert on overruns.
9. **Isolate framework boundaries** (ROS 2 callbacks, vendor SDK threads) behind `call_soon_threadsafe` or `run_coroutine_threadsafe` and queues.
10. **Make code testable**: inject clocks and devices, enable debug mode in tests, and cover timeout and cancellation paths.

### Common Pitfalls

1. **Forgetting `await`**: calling a coroutine function without awaiting it creates a coroutine that never runs ("coroutine was never awaited" warning).
2. **Blocking calls in coroutines** (`time.sleep`, `requests`, synchronous serial or file reads, heavy computation).
3. **Fire-and-forget tasks without references**, which may be garbage collected or fail silently.
4. **Swallowing `CancelledError`** with a broad `except` and not re-raising it.
5. **Unbounded queues and unbounded fan-out**, leading to memory growth and file-descriptor exhaustion.
6. **Missing `await writer.drain()`**, which lets output buffers grow without back-pressure.
7. **Using asyncio primitives from other threads**, or calling `asyncio.run` inside a running loop.
8. **Creating a global `Lock` or `Queue` at import time** on older Python versions where objects bound to a loop at construction caused errors. Create them inside the running loop (modern versions bind lazily, but this remains a safe habit).
9. **Assuming `gather` cancels siblings on failure.** It does not by default, so remaining tasks continue in the background.
10. **Race conditions across awaits**: check-then-act sequences that span an `await` can interleave with other tasks. Protect them with a `Lock` or restructure them.
11. **Long synchronous sections** hidden in callbacks or `__init__`, stalling heartbeats and watchdogs.
12. **Treating `sleep(0)` as free**: it yields once, but a loop of `await asyncio.sleep(0)` still consumes a CPU core.
13. **Reliance on `asyncio.shield` as a general safety net**, leaving orphaned work running after shutdown.
14. **Mixing event loops** (for example `run_until_complete` with a different loop than the one a library bound to), producing "attached to a different loop" errors.
15. **Windows and platform differences**: `add_signal_handler` is Unix only, and the default event loop policy and subprocess support differ on Windows. Test on the target OS.

**Conclusion**

`asyncio` gives Python programs a disciplined way to juggle many waiting activities on one thread: coroutines suspend at `await`, the event loop resumes them when I/O or timers are ready, and `TaskGroup`, timeouts, and cancellation provide structure for errors and shutdown. For robotics and automation it excels at supervision, networking, device polling through non-blocking or offloaded drivers, and integration with cloud and UI services. It does not provide parallelism or hard real-time guarantees, so blocking and CPU-heavy work must be offloaded, safety-critical behavior must be backed by independent watchdogs, and timing-critical loops belong in compiled or real-time components. Bound your queues, put timeouts on every external wait, handle cancellation deliberately, and test the failure paths.

**Related Topics**

- `TaskGroup`, `ExceptionGroup`, and `except*` semantics in depth
- `anyio` and Trio: structured concurrency libraries and backend-agnostic async code
- `aiohttp`, `httpx`, `websockets`, and ASGI servers (FastAPI, Starlette, `uvicorn`) for robot web services
- `uvloop` and event loop internals (selectors, transports, protocols)
- `rclpy` executors, callback groups, and async service clients in ROS 2
- Async gRPC (`grpc.aio`), MQTT clients (`aiomqtt`), and Zenoh or DDS bridges
- Serial and CAN access with `pyserial-asyncio`, `python-can` async interfaces
- Free-threaded CPython and multi-loop architectures
- Real-time considerations: `PREEMPT_RT`, CPU isolation, and moving control loops to C++
- Observability for async systems: structured logging, tracing, and task introspection tools
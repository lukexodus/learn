## Asynchronous and Event-Driven Programming Models


### Overview

Asynchronous and event-driven programming models structure software around responding to events (I/O completion, message arrival, timer expiry) as they occur, rather than blocking a thread while waiting for each one — an approach that can achieve high I/O concurrency without the per-thread overhead and shared-mutable-state hazards covered under multithreading and thread safety. In robotics software, event-driven models underlie ROS2's executor/callback architecture, network communication layers, and any component that must remain responsive while awaiting multiple independent, unpredictably-timed inputs.

### Synchronous/Blocking vs. Asynchronous Execution

```mermaid
flowchart TD
    subgraph Sync["Synchronous / Blocking"]
        A1[Call operation] --> A2[Thread blocks until complete]
        A2 --> A3[Continue execution]
    end
    subgraph Async["Asynchronous / Non-blocking"]
        B1[Initiate operation] --> B2[Thread continues immediately]
        B2 --> B3[...other work...]
        B4[Completion event fires] --> B5[Callback/continuation runs]
    end
```

**Key Points**

- A synchronous call blocks the calling thread until the operation completes, wasting that thread's ability to do other work during the wait — acceptable when the wait is short or when a thread genuinely has nothing else useful to do, but wasteful when many such waits must be handled concurrently
- An asynchronous call initiates the operation and returns control immediately, with completion signaled later via a callback, a future/promise, or an event delivered to an event loop — this allows a single thread to have many operations "in flight" simultaneously without needing one thread per operation
- The ROS2 service client's `call_async` pattern, introduced under services in ROS2, is a direct instance of this model: the call returns a future immediately, and the actual response is retrieved either by blocking on that future (converting back to synchronous behavior at the call site) or by attaching a callback that fires when the response arrives

### The Event Loop

Most event-driven systems are built around an **event loop**: a single-threaded (or a small, fixed pool of) execution context that repeatedly waits for the next ready event and dispatches it to its associated handler.

```mermaid
flowchart TD
    A[Event Loop] --> B{Any events ready?}
    B -->|No| C[Block efficiently — e.g., via epoll/select/kqueue]
    C --> B
    B -->|Yes| D[Dequeue next ready event]
    D --> E[Dispatch to registered handler/callback]
    E --> F[Handler runs to completion or yields]
    F --> B
```

**Key Points**

- The event loop's blocking wait (commonly implemented via OS mechanisms like `epoll` on Linux, `kqueue` on BSD/macOS, or `select`/`poll` more portably but less efficiently) is efficient precisely because the OS itself wakes the loop only when an actual event is ready, rather than the loop needing to poll continuously and waste CPU cycles
- A defining property of the classic single-threaded event loop model is that handlers are expected to run to completion quickly and never block — a handler that performs a long computation or a blocking I/O call stalls the entire event loop, preventing any other event from being dispatched until that handler finishes, which is the direct event-driven analog of the "keep ISRs minimal" discipline introduced under interrupt handling
- This is why CPU-bound or blocking work in an event-driven architecture is typically offloaded to a separate thread pool (with the result delivered back to the event loop via a completion event) rather than executed directly within an event handler — mirroring the ISR/deferred-work split from real-time operating system concepts, applied at the software architecture level rather than the interrupt-hardware level

### Callbacks, Futures/Promises, and async/await

**Key Points**

- **Callback-based**: the caller supplies a function to be invoked upon completion; simple and universally supported, but callback-heavy code composing many sequential asynchronous steps can become difficult to read and reason about ("callback hell") as nesting depth grows
- **Futures/Promises**: a future represents a value that will become available later; rather than supplying a callback upfront, the caller receives a handle that can be queried, waited on, or chained (`.then()`-style composition in many languages) — this decouples the initiation of an async operation from the specification of what happens with its result, improving composability over raw callbacks
- **async/await syntax**: a language-level facility (present in Python, C++20 coroutines, Rust, JavaScript, and others in various forms) allowing asynchronous code to be written in a sequential-looking style while the underlying execution remains non-blocking — the compiler/runtime transforms the sequential-looking code into the equivalent callback or state-machine structure automatically, addressing the callback-hell readability problem directly

```python
# Illustrative async/await style (Python asyncio)
import asyncio

async def read_sensor():
    await asyncio.sleep(0.01)  # simulates a non-blocking I/O wait
    return 42.0

async def control_loop():
    while True:
        value = await read_sensor()  # yields control while waiting, doesn't block the thread
        print(f"Sensor reading: {value}")
        await asyncio.sleep(0.1)

asyncio.run(control_loop())
```

**Key Points**

- `await` suspends the enclosing coroutine at that point, returning control to the event loop, which can run other ready coroutines/callbacks during the wait — this is cooperative multitasking: a coroutine that never awaits (i.e., performs a long blocking operation instead) still stalls the event loop exactly as a slow callback would in the pure-callback model above
- This cooperative nature is the key distinction from preemptive multithreading (introduced under multithreading and thread safety): control transfer between coroutines happens only at explicit `await` (or equivalent yield) points chosen by the code itself, not at arbitrary instructions chosen by a scheduler — this eliminates many classic race conditions by construction, since no other coroutine can run and mutate shared state except at points the current coroutine has explicitly yielded

### Event-Driven Architecture in ROS2

**Key Points**

- A ROS2 node's subscription, timer, and service callbacks are fundamentally event-driven: each fires in response to a specific event (message arrival, timer expiry, incoming request) dispatched by the node's **executor**, which functions as the event loop for that process
- `SingleThreadedExecutor` processes callbacks one at a time on a single thread, directly analogous to the classic single-threaded event loop model above, with the same "don't block inside a callback" discipline applying — a long-running or blocking callback stalls processing of every other callback on that executor, including timers and other subscriptions
- `MultiThreadedExecutor` relaxes this by dispatching callbacks across a thread pool, reintroducing the concurrent-execution thread-safety concerns covered under multithreading and thread safety for any state shared across callbacks — this is the direct connection between the event-driven model covered here and the synchronization-primitive discipline covered previously, since choosing a multi-threaded executor trades "no concurrent callback execution" for "must now handle concurrent access to shared node state correctly"
- Callback groups (mutually exclusive vs. reentrant) provide finer-grained control within a multi-threaded executor over which specific callbacks may run concurrently with each other, effectively letting a designer selectively reintroduce the single-threaded event-loop guarantee for a subset of related callbacks while allowing others to run in parallel

### Comparison: Event-Driven vs. Thread-Per-Connection/Task Models

**Example**

| Property | Event-Driven (single event loop) | Thread-per-task (one thread per concurrent operation) |
| --- | --- | --- |
| Memory overhead per concurrent operation | Low — no dedicated stack per operation | Higher — each thread requires its own stack |
| Context switch overhead at scale | None between cooperative yields — no OS-level context switch needed | OS-level context switching cost grows with thread count |
| Programming model complexity | Requires "never block in a handler" discipline; async/await syntax mitigates readability cost | Simpler sequential code per thread, but requires explicit synchronization for shared state |
| CPU-bound work handling | Must be offloaded to a separate thread/worker pool to avoid stalling the loop | Naturally parallelizes across cores if enough threads/cores available |
| Debuggability | Stack traces across `await` boundaries can be harder to follow than a straightforward thread's call stack | Each thread's stack trace is conventional and directly inspectable |
| Typical robotics fit | High-fan-in I/O (many topics/services/network connections converging on one process) | Compute-heavy parallel work (e.g., point cloud processing across multiple cores) |

[Inference] Many production robotics systems combine both models rather than choosing one exclusively — an event-driven executor handling the high volume of low-latency-but-lightweight callback dispatch (subscriptions, service calls, timers), with genuinely CPU-bound work explicitly delegated to a separate thread pool so it doesn't stall that event loop, reflecting the general "offload blocking/heavy work out of the event handler" principle rather than a strict either-or architectural choice.

### Common Pitfalls in Event-Driven Design

**Key Points**

- **Blocking the event loop**: performing a long computation, a blocking file/network I/O call, or (in the ROS2 context specifically) a synchronous service call from within a single-threaded executor's callback — the deadlock hazard noted under both the ROS2 services item and the multithreading item is one specific, severe instance of this broader pitfall
- **Unbounded callback/event queuing**: if events arrive faster than the event loop can process them and no backpressure mechanism exists, the queue of pending events grows without bound, eventually exhausting memory — this is a distinct but related concern to the QoS depth settings discussed under ROS2 services/actions/parameters, where a bounded queue depth is one form of deliberate backpressure
- **Callback lifetime and dangling references**: a callback capturing a reference to an object that is destroyed before the callback fires (e.g., a lambda capturing `this` on an object that goes out of scope before an async operation completes) is a common and often difficult-to-diagnose bug class specific to callback-based asynchronous code, distinct from the thread-safety hazards of the multithreaded model but comparably serious

---

**Related Topics**

- ROS2 executor models and callback group semantics (`SingleThreadedExecutor`, `MultiThreadedExecutor`, mutually exclusive vs. reentrant groups)
- C++20 coroutines and their application to embedded/robotics asynchronous I/O
- Backpressure and bounded-queue design for high-throughput event-driven pipelines
- Actor-model architectures as a structured alternative combining message-passing and event-driven dispatch
- `epoll`/`kqueue`-based I/O multiplexing internals underlying efficient event loop implementations
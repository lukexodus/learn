## Testing Asynchronous and Message Driven Code


### Overview

**Asynchronous code** does not complete its work before returning control to the caller. Results arrive later through callbacks, futures, promises, coroutines, events, or messages. **Message-driven code** structures a system as independent components (nodes, actors, services, tasks) that communicate by sending messages over channels such as queues, topics, sockets, or buses. The sender does not wait for the receiver to finish processing, and the receiver reacts whenever a message arrives.

Robotics and automation software is dominated by this style. A typical stack has sensor drivers publishing data streams, perception and planning nodes subscribing and republishing, a controller consuming setpoints at a fixed rate, services and actions for request-response and long-running goals, and a supervisory layer reacting to events. Middleware such as ROS 2 (DDS-based publish/subscribe), MQTT, OPC UA, ZeroMQ, AMQP brokers, and CAN or fieldbus protocols carries the messages.

Testing this style is hard because the **observable result of a stimulus is delayed, may arrive in varying order, may be lost, and may be produced by several concurrent components**. A test that sends a message and immediately asserts on the response will fail or pass by chance. The discipline is to decide *what to wait for*, *how to observe it*, *what ordering to assert*, and *how to isolate the component from the rest of the system*.

**Key Points**

- The central problem is **synchronization between the test and the system under test (SUT)**: the test must wait for the right event, for the right duration, and no longer.
- Replace fixed `sleep` calls with **condition-based waits, futures, latches, or event captures** bounded by a timeout.
- Test at the **lowest level that exposes the behavior**: pure message-handling logic with direct calls first, then component tests with fake transports, then integration tests with the real middleware.
- **Control time and scheduling** (injected clocks, deterministic executors, simulated networks) so tests are fast and repeatable.
- Assert only the **ordering and delivery guarantees the system actually provides**. Compare unordered results as sets or multisets.
- Test the **failure modes of messaging** explicitly: loss, duplication, reordering, delay, backpressure, slow consumers, and disconnects.
- Pass-or-fail verdicts need **timeouts on every blocking operation** so a missing message becomes a clear failure rather than a hung pipeline.
- Real middleware behavior (discovery time, QoS, buffering) varies by implementation and version. Treat those details as configuration to verify, not assumptions.

### Terminology

| Term | Definition |
| --- | --- |
| **Asynchronous operation** | An operation that returns before its result is available; completion is signaled later |
| **Callback** | A function invoked by the framework when an event or result is ready |
| **Future / promise** | An object representing a value that will be available later |
| **Coroutine / async-await** | Language construct for writing asynchronous code in a sequential style |
| **Event loop / executor** | The scheduler that runs callbacks and tasks, often single-threaded |
| **Publish/subscribe (pub/sub)** | Pattern where publishers send messages to a topic and any number of subscribers receive them |
| **Request/reply (service)** | Pattern where a client sends a request and awaits a correlated response |
| **Action / long-running goal** | Pattern with goal, feedback, result, and cancellation for tasks that take time |
| **Queue / channel** | Buffer that holds messages between producer and consumer |
| **Backpressure** | Mechanism by which a slow consumer signals or forces a producer to slow down |
| **Quality of Service (QoS)** | Delivery policy: reliability, durability, history depth, deadline, and so on |
| **At-most-once / at-least-once / exactly-once** | Delivery guarantee classes; at-least-once implies possible duplicates |
| **Idempotent handler** | A handler whose repeated execution with the same message has the same effect as one execution |
| **Correlation ID** | Identifier linking a response to the request that caused it |
| **Test double** | Stub, fake, mock, or spy replacing a real collaborator in a test |
| **Quiescence** | State in which no more messages are in flight and no handlers are running |

### Why Asynchronous Tests Fail

```mermaid
sequenceDiagram
    participant T as Test
    participant S as SUT (node)
    participant B as Message bus
    T->>B: publish(command)
    Note over T: BAD: assert now (response not yet produced)
    B->>S: deliver(command) [after delay]
    S->>S: process
    S->>B: publish(response)
    B->>T: deliver(response) [after delay]
    Note over T: GOOD: wait for response event with timeout, then assert
```

| Failure Cause | Mechanism | Remedy |
| --- | --- | --- |
| **Assertion before completion** | Test checks result before the handler has run | Wait on a condition, future, or event |
| **Fixed sleep too short** | Loaded machine takes longer than the guess | Condition-based wait with generous timeout |
| **Fixed sleep too long** | Suite becomes slow | Same; passing runs finish as soon as the condition holds |
| **Lost message at startup** | Publisher sends before subscriber connects (discovery delay) | Wait for readiness (connection count, handshake) before publishing |
| **Assumed ordering** | Test relies on cross-channel ordering that is not guaranteed | Assert per-channel order only; compare others as sets |
| **Shared state between tests** | Leftover messages or subscriptions from a prior test | Isolate namespaces, drain queues, tear down fully |
| **Unobserved exception** | Error in a callback or task is swallowed | Capture and surface errors from background tasks |
| **Leaked tasks and threads** | Background work outlives the test | Explicit shutdown and join in teardown |
| **Hang** | A message never arrives; test waits forever | Timeout on every wait; global per-test timeout |

### Test Pyramid for Message-Driven Systems

```mermaid
flowchart TB
    A[System / end-to-end<br/>real middleware, multiple nodes, optional hardware or simulator] --> B[Integration<br/>real middleware, a few nodes, controlled environment]
    B --> C[Component<br/>one node, fake or in-process transport, test doubles]
    C --> D[Unit<br/>pure handler logic, direct function calls, no transport]
    style D fill:#e8f5e9,stroke:#2e7d32
    style A fill:#ffebee,stroke:#c62828
```

| Level | What Is Real | What Is Faked | Speed | Targets |
| --- | --- | --- | --- | --- |
| **Unit** | The handler function or state machine | Everything else | Microseconds | Decision logic, parsing, state transitions |
| **Component** | One node and its internal wiring | Transport, other nodes, clock, hardware | Milliseconds | Node behavior: message in, message out |
| **Integration** | Real middleware, a few real nodes | Hardware, sometimes simulator | Seconds | Interfaces, QoS, discovery, serialization |
| **System** | Whole stack | Possibly the plant (simulator) | Seconds to minutes | End-to-end behavior, timing, fault handling |

Most defects live in handler logic and state machines, so push as many checks as possible to the unit and component levels, and reserve real-middleware tests for the properties only they can reveal.

### Strategy 1: Separate Logic From Transport

The most testable asynchronous design isolates **message handling logic** from the **mechanism that delivers messages**. The handler is a plain function or state machine that takes a message (and perhaps a clock) and returns outputs or state changes. A thin adapter connects it to the real middleware.



```
[Middleware callback] -> [thin adapter: decode, call handler, publish result] -> [pure handler logic]
```

The handler can be tested with ordinary synchronous tests: call it, check the return value or emitted messages. No waiting, threads, or network are involved.

#### Python Example: Pure Handler as a State Machine

```python
# gripper_logic.py
from dataclasses import dataclass, field
from enum import Enum, auto

class State(Enum):
    OPEN = auto()
    CLOSING = auto()
    CLOSED = auto()
    FAULT = auto()

@dataclass
class GripperLogic:
    state: State = State.OPEN
    outputs: list = field(default_factory=list)   # messages the logic wants to emit

    def on_command(self, cmd: str):
        if self.state is State.FAULT:
            self.outputs.append(("status", "REJECTED_FAULT"))
            return
        if cmd == "CLOSE" and self.state is State.OPEN:
            self.state = State.CLOSING
            self.outputs.append(("motor", "FORWARD"))
        elif cmd == "OPEN" and self.state in (State.CLOSED, State.CLOSING):
            self.state = State.OPEN
            self.outputs.append(("motor", "REVERSE"))
        else:
            self.outputs.append(("status", "IGNORED"))

    def on_position(self, pos: float):
        if self.state is State.CLOSING and pos >= 0.95:
            self.state = State.CLOSED
            self.outputs.append(("motor", "STOP"))
            self.outputs.append(("status", "CLOSED"))

    def on_overcurrent(self):
        self.state = State.FAULT
        self.outputs.append(("motor", "STOP"))
        self.outputs.append(("status", "FAULT"))
```

```python
# test_gripper_logic.py
from gripper_logic import GripperLogic, State

def test_close_sequence_reaches_closed():
    g = GripperLogic()
    g.on_command("CLOSE")
    g.on_position(0.5)
    assert g.state is State.CLOSING            # not done yet
    g.on_position(0.96)
    assert g.state is State.CLOSED
    assert ("motor", "STOP") in g.outputs

def test_overcurrent_forces_fault_and_blocks_commands():
    g = GripperLogic()
    g.on_command("CLOSE")
    g.on_overcurrent()
    g.outputs.clear()
    g.on_command("OPEN")
    assert g.state is State.FAULT
    assert g.outputs == [("status", "REJECTED_FAULT")]

def test_duplicate_close_is_ignored():
    g = GripperLogic()
    g.on_command("CLOSE")
    g.outputs.clear()
    g.on_command("CLOSE")                      # duplicate delivery
    assert g.outputs == [("status", "IGNORED")]
```

These tests are synchronous, instantaneous, and deterministic. They also exercise message-driven edge cases (duplicate and out-of-state messages) by direct calls.

### Strategy 2: Synchronizing With Asynchronous Results

When code runs asynchronously, the test must **wait on a signal**, not on elapsed time.

#### Condition-Based Wait Helper

```python
import time

def wait_until(predicate, timeout=5.0, interval=0.005, message="condition not met"):
    """Poll predicate() until truthy; raise with a clear message on timeout."""
    deadline = time.monotonic() + timeout
    last = None
    while time.monotonic() < deadline:
        last = predicate()
        if last:
            return last
        time.sleep(interval)
    raise AssertionError(f"timeout after {timeout}s waiting for: {message} (last value: {last!r})")
```

Use `time.monotonic()` for deadlines. Wall-clock time can jump.

#### Event, Latch, and Future Based Waiting

Prefer a primitive that the SUT signals directly when it is available. Polling is the fallback.

```python
import threading

def test_callback_invoked_with_expected_payload(component):
    done = threading.Event()
    received = []

    def on_result(value):
        received.append(value)
        done.set()

    component.request_async("measure", callback=on_result)
    assert done.wait(timeout=3.0), "callback never invoked"
    assert received == [42.0]
```

```cpp
#include <chrono>
#include <future>
#include <gtest/gtest.h>

using namespace std::chrono_literals;

TEST(AsyncTest, FutureResolvesWithinTimeout) {
  std::promise<int> p;
  auto f = p.get_future();

  // component completes the promise from another thread
  std::thread worker([&] { std::this_thread::sleep_for(20ms); p.set_value(42); });

  ASSERT_EQ(f.wait_for(2s), std::future_status::ready) << "result not produced in time";
  EXPECT_EQ(f.get(), 42);
  worker.join();
}
```

The `sleep_for` inside the worker simulates the SUT's own latency. The test itself waits on the future with a generous timeout.

#### Asyncio Coroutines

For `async`/`await` code, use a test framework integration (for example, `pytest-asyncio` or `anyio`'s pytest plugin) and `asyncio.wait_for` for bounded waits. Confirm the current plugin API and configuration mode for the version you install [Unverified].

```python
import asyncio
import pytest

@pytest.mark.asyncio
async def test_sensor_stream_yields_samples(sensor_stream):
    samples = []
    async def collect():
        async for s in sensor_stream:
            samples.append(s)
            if len(samples) == 5:
                return
    await asyncio.wait_for(collect(), timeout=2.0)       # bounded; raises TimeoutError on hang
    assert len(samples) == 5
```

```python
@pytest.mark.asyncio
async def test_handler_error_is_not_swallowed(bus):
    task = asyncio.create_task(bus.run())                # background task
    await bus.publish("bad-message")
    with pytest.raises(ValueError):
        await asyncio.wait_for(task, timeout=2.0)        # surface the task's exception
```

A background task that fails silently is a common source of false passes. Always `await` tasks or add a done-callback that records exceptions.

#### Waiting for Readiness, Not Just Results

In discovery-based middleware, a publisher and subscriber need time to find each other. Messages published before the connection is established can be lost (depending on QoS). Wait for a **readiness condition** first:

```python
def wait_for_subscribers(publisher, expected=1, timeout=5.0):
    wait_until(lambda: publisher.subscriber_count() >= expected,
               timeout=timeout, message=f"{expected} subscriber(s) to connect")

def test_command_roundtrip(node, command_pub, status_sub):
    wait_for_subscribers(command_pub, 1)                 # readiness handshake
    command_pub.publish({"cmd": "CLOSE"})
    msg = wait_until(lambda: status_sub.latest(), timeout=3.0, message="status message")
    assert msg["state"] == "CLOSING"
```

Where the middleware offers a durable or "latched" QoS (the last message is retained for late joiners), tests can use it, but verify that the QoS settings on both sides are compatible, since incompatible QoS can prevent any delivery. The exact API depends on the middleware and version [Unverified].

### Strategy 3: Capturing and Inspecting Messages

A **message recorder (spy)** subscribes to a channel and stores every message with its arrival time and sequence, so the test can wait for a count or a condition and then examine the full history.

```python
import threading
import time
from collections import deque

class MessageRecorder:
    """Thread-safe capture of messages with arrival timestamps."""
    def __init__(self):
        self._lock = threading.Lock()
        self._cond = threading.Condition(self._lock)
        self._items = []                                 # (timestamp, message)

    def __call__(self, msg):                             # usable as a subscriber callback
        with self._cond:
            self._items.append((time.monotonic(), msg))
            self._cond.notify_all()

    def wait_for_count(self, n, timeout=5.0):
        deadline = time.monotonic() + timeout
        with self._cond:
            while len(self._items) < n:
                remaining = deadline - time.monotonic()
                if remaining <= 0:
                    raise AssertionError(f"expected {n} messages, got {len(self._items)}")
                self._cond.wait(remaining)
            return [m for _, m in self._items[:n]]

    def wait_for(self, predicate, timeout=5.0):
        deadline = time.monotonic() + timeout
        with self._cond:
            while not any(predicate(m) for _, m in self._items):
                remaining = deadline - time.monotonic()
                if remaining <= 0:
                    raise AssertionError("no message satisfied the predicate")
                self._cond.wait(remaining)
            return next(m for _, m in self._items if predicate(m))

    def messages(self):
        with self._lock:
            return [m for _, m in self._items]

    def timestamps(self):
        with self._lock:
            return [t for t, _ in self._items]

    def clear(self):
        with self._lock:
            self._items.clear()
```

A condition variable lets the test block efficiently until the awaited message arrives. It avoids both busy-waiting and arbitrary sleeps.

#### Negative Assertions ("Nothing Should Happen")

Asserting that a message is **not** sent is harder, because you cannot wait for something that never arrives. Options:

- **Quiescence-based:** run the system until it is idle (see below), then assert that no message was recorded.
- **Bounded observation window:** wait a fixed, justified window (for example, twice the maximum legitimate response latency) and assert no message arrived. State the rationale, because a short window can miss a late message.
- **Virtual-time advance:** with a controlled clock, advance time by the window and process all due events. The result is exact and instantaneous.

```python
def assert_no_message(recorder, window_s, description):
    time.sleep(window_s)                                  # a real-time window; prefer virtual time when possible
    assert recorder.messages() == [], f"unexpected message(s): {description}"
```

Negative assertions with real time are inherently probabilistic. Prefer virtual time or quiescence.

### Strategy 4: Fake Transports and Deterministic Message Delivery

For component tests, replace the real middleware with an **in-memory bus** that the test controls. This removes network, discovery, and threading variation, and it allows deliberate construction of specific orderings.

```python
class InMemoryBus:
    """Synchronous, deterministic message bus for component tests."""
    def __init__(self):
        self._subs = {}                  # topic -> list of callbacks
        self.log = []                    # (topic, message) history

    def subscribe(self, topic, callback):
        self._subs.setdefault(topic, []).append(callback)

    def publish(self, topic, message):
        self.log.append((topic, message))
        for cb in list(self._subs.get(topic, [])):
            cb(message)                  # delivered immediately, in subscription order
```

A **manually pumped bus** queues messages and delivers them only when the test calls `deliver_next()` or `deliver_all()`. That gives full control over ordering, delay, loss, and duplication.

```python
from collections import deque

class ManualBus:
    """Queue-based bus: the test decides when and in what order messages are delivered."""
    def __init__(self):
        self._subs = {}
        self._pending = deque()          # (topic, message)

    def subscribe(self, topic, callback):
        self._subs.setdefault(topic, []).append(callback)

    def publish(self, topic, message):
        self._pending.append((topic, message))

    def deliver_next(self):
        topic, msg = self._pending.popleft()
        for cb in self._subs.get(topic, []):
            cb(msg)

    def deliver_all(self, max_steps=10_000):
        steps = 0
        while self._pending:
            self.deliver_next()
            steps += 1
            if steps > max_steps:
                raise AssertionError("message storm: delivery did not reach quiescence")

    # fault-injection hooks for tests
    def drop_next(self):
        self._pending.popleft()

    def duplicate_next(self):
        self._pending.appendleft(self._pending[0])

    def swap_first_two(self):
        self._pending[0], self._pending[1] = self._pending[1], self._pending[0]
```

```python
def test_node_handles_reordered_config_and_command():
    bus = ManualBus()
    node = Node(bus)                                     # subscribes to "config" and "command"
    bus.publish("command", {"cmd": "START"})
    bus.publish("config", {"rate_hz": 10})
    bus.swap_first_two()                                 # config now arrives first
    bus.deliver_all()
    assert node.state == "RUNNING"

    # the opposite order: command before config must be handled by specification
    bus2 = ManualBus(); node2 = Node(bus2)
    bus2.publish("command", {"cmd": "START"})
    bus2.publish("config", {"rate_hz": 10})
    bus2.deliver_all()
    assert node2.state == "WAITING_FOR_CONFIG"           # per the specified behavior
```

By constructing both orderings explicitly, the test turns a rare race into two deterministic cases. The `max_steps` guard turns an infinite message loop (two components endlessly answering each other) into a clear failure.

#### Test Double Types for Messaging

| Double | Role in Message Tests |
| --- | --- |
| **Stub** | Replies with canned messages when a request arrives (a fake service) |
| **Fake** | Working simplified implementation (an in-memory broker or bus) |
| **Spy / recorder** | Captures messages for later assertions |
| **Mock** | Verifies that expected messages were sent with expected content and count |
| **Dummy publisher** | Emits scripted input streams at chosen times |

### Strategy 5: Controlling Time in Message-Driven Code

Message-driven systems are full of timers: periodic publishers, timeouts waiting for replies, heartbeats, rate limiters, debounce windows. Inject a clock and a timer scheduler, then advance them from the test.

```python
import heapq

class FakeScheduler:
    """Deterministic virtual time with scheduled callbacks."""
    def __init__(self):
        self.now = 0.0
        self._heap = []                  # (time, seq, callback)
        self._seq = 0

    def call_later(self, delay, callback):
        heapq.heappush(self._heap, (self.now + delay, self._seq, callback))
        self._seq += 1

    def advance(self, dt):
        target = self.now + dt
        while self._heap and self._heap[0][0] <= target:
            t, _, cb = heapq.heappop(self._heap)
            self.now = t                 # time moves to each event, in order
            cb()
        self.now = target
```

```python
class HeartbeatMonitor:
    def __init__(self, sched, timeout, on_lost):
        self.sched, self.timeout, self.on_lost = sched, timeout, on_lost
        self._gen = 0
        self._arm()

    def _arm(self):
        self._gen += 1
        gen = self._gen
        self.sched.call_later(self.timeout, lambda: self._fire(gen))

    def _fire(self, gen):
        if gen == self._gen:             # only the latest armed timer counts
            self.on_lost()

    def heartbeat(self):
        self._arm()                      # restart the countdown

def test_heartbeat_loss_detected_exactly_at_timeout():
    sched, lost = FakeScheduler(), []
    mon = HeartbeatMonitor(sched, timeout=1.0, on_lost=lambda: lost.append(sched.now))
    sched.advance(0.9);  mon.heartbeat()
    sched.advance(0.9);  assert lost == []              # restarted: 0.9 s since last beat
    sched.advance(0.2);  assert lost == [1.9]           # fires exactly 1.0 s after the last beat
```

No real time passes, and the exact firing instant is verified. In robotics middleware that supports a simulated clock source, run nodes with simulated time and have the test publish clock ticks, so every timer and rate limiter follows test-controlled time. Verify the mechanism available in your middleware and version [Unverified].

**Limits.** A fake clock verifies logic, not real-time performance. Latency, jitter, and deadline behavior under real scheduling must still be measured on the target.

### Strategy 6: Reaching Quiescence

A reliable way to know that "everything that was going to happen has happened" is to wait for **quiescence**: no pending messages, no running handlers, and no scheduled timers that will produce more work in the observed window.

Approaches:

- **Drain the queue (deterministic bus):** `deliver_all()` returns when nothing is pending.
- **Barrier message:** send a sentinel message through the same channel(s) behind the stimulus. When the sentinel comes out the other side, everything sent before it on that channel has been processed (valid only when the channel preserves order).
- **Idle detection in an executor:** some executors and event loops expose an "idle" or "run until no more ready work" operation. In asyncio-style code, you can await completion of all tasks you created (`asyncio.gather`) rather than guessing durations.
- **Counters:** compare messages sent versus processed, using counters exposed by the component.

```python
def flush_through(pipeline, timeout=3.0):
    """Send a sentinel behind prior messages and wait for it to emerge (ordered channel only)."""
    marker = object()
    out = MessageRecorder()
    pipeline.on_output(lambda m: out(m) if m is marker else None)
    pipeline.send(marker)                                 # a handler must pass unknown markers through
    out.wait_for_count(1, timeout)
```

The barrier technique relies on the channel's ordering guarantee. Where messages can overtake each other, it proves less, so confirm the guarantee first.

### Strategy 7: Ordering, Duplication, and Delivery Guarantees

State explicitly what the system guarantees, then assert exactly that.

| Guarantee | Test Implication |
| --- | --- |
| **Per-channel FIFO order** | Assert order within one topic or queue from one publisher |
| **No cross-channel ordering** | Do not assert the relative order of messages on different topics |
| **Multiple publishers** | Interleaving between publishers is unspecified; assert per-publisher order |
| **At-most-once** | Loss is allowed; handlers must tolerate gaps |
| **At-least-once** | Duplicates are possible; handlers should be idempotent |
| **Exactly-once** | Usually achieved by combining at-least-once delivery with idempotent processing, verified end to end |

```python
from collections import Counter

def test_all_messages_delivered_with_per_publisher_order(bus_under_test, publishers):
    recorder = MessageRecorder()
    bus_under_test.subscribe("telemetry", recorder)
    for p in publishers:
        p.start_burst(count=200)
    msgs = recorder.wait_for_count(len(publishers) * 200, timeout=10.0)

    # Completeness as a multiset: independent of cross-publisher interleaving.
    assert Counter((m["src"], m["seq"]) for m in msgs) == Counter(
        (p.name, i) for p in publishers for i in range(200)
    )

    # Order within each publisher's stream is guaranteed.
    for p in publishers:
        seqs = [m["seq"] for m in msgs if m["src"] == p.name]
        assert seqs == sorted(seqs)
```

#### Idempotency Tests

For at-least-once delivery, send the same message twice (same ID) and verify the effect is applied once.

```python
def test_duplicate_order_message_applies_once(order_service, bus):
    bus.publish("orders", {"id": "A-17", "qty": 5})
    bus.publish("orders", {"id": "A-17", "qty": 5})       # duplicate delivery
    bus.deliver_all()
    assert order_service.inventory_reserved("A-17") == 5  # not 10
```

#### Sequence Numbers and Gap Detection

Components that must detect loss or reordering typically use sequence numbers. Test that a gap triggers the specified reaction (request retransmission, mark data stale, enter a degraded mode), that a duplicate is dropped, and that a late out-of-order message is handled per the specification.

### Strategy 8: Request/Reply, Services, and Actions

Request/reply patterns add correlation, timeouts, and error replies.

**What to test**

- **Correct correlation:** with several outstanding requests, each reply reaches the right caller (correlation ID matching).
- **Timeouts:** when no reply arrives, the caller fails or retries as specified, and a late reply after a timeout is ignored safely.
- **Error replies:** the server reports failures with a defined error, and the client handles them.
- **Concurrency:** multiple clients and overlapping requests do not corrupt each other's state.
- **Service unavailable:** the client behaves correctly when the server is absent at call time or disappears mid-request.

**Long-running actions** (goal, feedback, result, cancel) add a state machine to test:

```mermaid
stateDiagram-v2
    [*] --> Accepted: goal received
    Accepted --> Executing: start
    Executing --> Executing: feedback published
    Executing --> Succeeded: goal reached
    Executing --> Aborted: internal failure
    Executing --> Canceling: cancel requested
    Canceling --> Canceled: stop confirmed
    Accepted --> Rejected: invalid goal
    Succeeded --> [*]
    Aborted --> [*]
    Canceled --> [*]
    Rejected --> [*]
```

| Scenario | Assertion |
| --- | --- |
| Valid goal | Goal accepted, feedback arrives at the expected rate, a single terminal result is delivered |
| Invalid goal | Rejected with a defined reason; no motion started |
| Cancel during execution | Cancel acknowledged, actuators stopped, terminal state is Canceled |
| Cancel after completion | Cancel is harmless; result unchanged |
| Preemption by a new goal | Old goal terminates per the specified policy; new goal runs |
| Client disconnects | Server reaches a safe state and does not leak the goal |
| Exactly one terminal state | No goal reports both Succeeded and Canceled |

```python
def test_cancel_during_execution_stops_motor(action_server, motor_recorder, client):
    handle = client.send_goal({"target": 1.0})
    action_server.wait_for_state(handle, "EXECUTING", timeout=2.0)
    client.cancel(handle)
    assert action_server.wait_for_terminal(handle, timeout=2.0) == "CANCELED"
    motor_recorder.wait_for(lambda m: m["cmd"] == "STOP", timeout=1.0)
```

### Strategy 9: Queues, Backpressure, and Slow Consumers

Queues decouple speed but hide overload. Test what happens when the producer outruns the consumer.

| Scenario | What to Verify |
| --- | --- |
| **Bounded queue full** | The specified policy occurs: drop oldest, drop newest, block, or reject with an error |
| **Slow consumer** | Memory does not grow without bound; backpressure reaches the producer if designed to |
| **Burst** | No loss beyond the documented policy; latency recovers after the burst |
| **Stale data** | A control node discards or flags old sensor data instead of acting on it |
| **Consumer crash and restart** | Messages are handled according to durability and acknowledgement semantics |
| **Message storm** | Feedback loops between components terminate or are rate-limited |

```python
import queue

def test_bounded_queue_drops_oldest_when_full():
    q = DropOldestQueue(maxsize=3)
    for i in range(5):
        q.put(i)
    assert q.drain() == [2, 3, 4]                         # oldest two dropped, newest three kept
    assert q.dropped_count == 2                           # the loss is observable, not silent
```

Expose **counters** (dropped, overrun, queue depth, handler duration) from the component. These make loss and overload assertable instead of invisible.

For control inputs, test **latest-wins** semantics: a controller consuming a command stream should act on the most recent valid command and discard stale ones, so a backlog never causes the robot to execute outdated instructions.

### Strategy 10: Concurrency Within Asynchronous Code

Callbacks often run on multiple threads (a multithreaded executor, a thread pool, or separate driver threads). Shared state touched from several callbacks needs protection.

- **Run data-race detectors** (ThreadSanitizer, Helgrind) on component tests. A race may not change the final result on a given run, but the detector can still flag it.
- **Stress:** run the test many times with several publishers and with CPU load.
- **Callback group and executor configuration:** in frameworks where callbacks can be mutually exclusive or reentrant, test with the production configuration. A single-threaded test executor can hide races that appear under a multithreaded one, and the reverse can create spurious reentrancy.
- **Deadlock via blocking inside callbacks:** a callback that blocks waiting for a reply that must be processed by the same single-threaded executor can deadlock. Test request/reply paths under the real executor configuration, with timeouts.



```
cmake -DCMAKE_CXX_FLAGS="-fsanitize=thread -g -O1" ..
./component_tests --gtest_repeat=200 --gtest_shuffle
```

### Strategy 11: Testing With Real Middleware (Integration Level)

Some behavior exists only with the real transport: serialization and message definitions, QoS compatibility, discovery, namespace and remapping, and cross-process behavior.

**Isolation practices**

- **Unique namespaces or domains per test or per worker**, so parallel runs and leftover participants do not interfere. Many middlewares support separating traffic by a domain identifier or topic prefix. Verify the isolation mechanism for your middleware [Unverified].
- **Ephemeral ports and addresses** for socket-based transports. Bind to port 0 and read back the assigned port, or let the service report its own port.
- **Process lifecycle management.** Start nodes as subprocesses or in-process fixtures and always tear them down, including on failure, to avoid leaked participants that pollute later tests.
- **Readiness and shutdown handshakes.** Wait for all nodes to be ready before stimulating, and shut down cleanly after.
- **Pinned middleware version and configuration.** QoS defaults and discovery timing differ between implementations and releases.

```python
import pytest

@pytest.fixture
def isolated_domain(worker_id):
    """Give each test (and each xdist worker) its own messaging domain."""
    domain = allocate_unique_domain(worker_id)            # project-specific helper
    yield domain
    release_domain(domain)

@pytest.fixture
def running_node(isolated_domain):
    proc = launch_node(domain=isolated_domain)            # starts subprocess
    try:
        wait_for_node_ready(proc, timeout=10.0)
        yield proc
    finally:
        proc.terminate()
        proc.wait(timeout=5.0)                            # guarantee cleanup, even on failure
```

#### Integration Test Skeleton

```python
def test_end_to_end_command_to_actuator(isolated_domain, running_node):
    client = Client(domain=isolated_domain)
    motor = MessageRecorder()
    client.subscribe("motor/cmd", motor)

    wait_for_subscribers(client.publisher("arm/cmd"), expected=1, timeout=5.0)
    client.publish("arm/cmd", {"target": 0.5})

    msg = motor.wait_for(lambda m: "duty" in m, timeout=3.0)
    assert 0.0 <= msg["duty"] <= 1.0
```

#### QoS and Interface Contract Tests

- **Compatibility:** a publisher and subscriber with specific reliability and durability settings must actually connect. Test the configurations used in production.
- **Message schema:** serialize and deserialize every message type, including optional fields, boundary values, and unknown-field handling, to catch interface drift.
- **Deadline and liveliness policies:** where the middleware provides them, test that a missed deadline or lost publisher triggers the callback.
- **Contract tests between teams:** a provider and consumer share a recorded contract (message shape and semantics) that both sides test against independently.

**Note:** QoS semantics, default values, and discovery behavior differ between middleware implementations and versions. Treat the details above as items to verify against your middleware's documentation.

### Strategy 12: Fault Injection for Messaging

Inject the faults that real networks and processes produce, using seeded generators so failures replay exactly.

| Fault | Injection Method | Expected Behavior |
| --- | --- | --- |
| **Message loss** | Drop messages with a seeded probability | Timeout, retry, interpolation, or degraded mode as specified |
| **Delay / latency spike** | Hold messages for a configured time | Stale-data detection; no action on obsolete data |
| **Reordering** | Swap delivery order | Sequence handling; no state corruption |
| **Duplication** | Deliver a message twice | Idempotent handling |
| **Corruption** | Flip bits or truncate payloads | Rejection by checksum or validation; no crash |
| **Partition / disconnect** | Cut the link for a period | Detect loss of peer, enter safe state, resynchronize on reconnect |
| **Node crash and restart** | Kill and relaunch a node | Peers recover; no stuck state; durable data handled per policy |
| **Slow consumer** | Throttle a subscriber | Backpressure or defined drop policy |
| **Clock jump or skew** | Step or skew timestamps | Monotonic-time logic unaffected; association logic robust |

```python
import random

class FaultInjectingBus:
    """Wraps a ManualBus-like bus with seeded loss, duplication, and reordering."""
    def __init__(self, inner, seed=0, drop_p=0.0, dup_p=0.0, reorder_p=0.0):
        self.inner, self.rng = inner, random.Random(seed)
        self.drop_p, self.dup_p, self.reorder_p = drop_p, dup_p, reorder_p
        self._buffer = []

    def subscribe(self, topic, cb):
        self.inner.subscribe(topic, cb)

    def publish(self, topic, msg):
        if self.rng.random() < self.drop_p:
            return
        self._buffer.append((topic, msg))
        if self.rng.random() < self.dup_p:
            self._buffer.append((topic, msg))
        if self.rng.random() < self.reorder_p and len(self._buffer) >= 2:
            self._buffer[-1], self._buffer[-2] = self._buffer[-2], self._buffer[-1]

    def flush(self):
        for topic, msg in self._buffer:
            self.inner.publish(topic, msg)
        self._buffer.clear()
        self.inner.deliver_all()

@pytest.mark.parametrize("seed", range(50))
def test_state_estimator_survives_lossy_reordered_stream(seed):
    bus = FaultInjectingBus(ManualBus(), seed=seed, drop_p=0.1, dup_p=0.05, reorder_p=0.1)
    est = StateEstimator(bus)
    for i in range(200):
        bus.publish("imu", {"seq": i, "gyro": 0.01})
    bus.flush()
    assert est.output_is_finite()                         # invariant, not an exact value
    assert est.dropped_stale_count >= 0                   # counters remain consistent
```

Parametrizing over seeds explores many fault patterns while keeping each failing case reproducible by its seed.

### Strategy 13: Property-Based and Model-Based Testing

Message handling has a large input space (sequences of messages in varied orders). Property-based tests generate message sequences and check invariants after each step or at the end.

```python
from hypothesis import given, strategies as st, settings

msg = st.one_of(
    st.tuples(st.just("command"), st.sampled_from(["OPEN", "CLOSE"])),
    st.tuples(st.just("position"), st.floats(min_value=0.0, max_value=1.0, allow_nan=False)),
    st.tuples(st.just("overcurrent"), st.just(None)),
)

@settings(max_examples=500, deadline=None)
@given(st.lists(msg, max_size=60))
def test_gripper_invariants_hold_for_any_message_sequence(sequence):
    g = GripperLogic()
    for kind, value in sequence:
        if kind == "command":       g.on_command(value)
        elif kind == "position":    g.on_position(value)
        else:                       g.on_overcurrent()
        # invariants checked after every message
        assert g.state in set(State)
        if g.state is State.FAULT:
            assert all(o != ("motor", "FORWARD") for o in g.outputs[-1:])   # no forward drive in fault
```

For stateful protocols, **model-based testing** compares the SUT to a simple reference model driven by the same message sequence. Stateful property-testing facilities (for example, rule-based state machines in property-testing libraries) can generate and shrink such sequences. Check your library's stateful-testing API [Unverified].

### Strategy 14: Observability for Diagnosis

Asynchronous failures are hard to diagnose after the fact, so build observability into components and into the test harness.

- **Structured logging** with timestamps, node name, message ID or sequence number, and correlation ID.
- **Counters and gauges:** messages received, processed, dropped, duplicated, rejected, queue depth, handler duration.
- **Trace IDs** propagated through the message chain so one stimulus can be followed across components.
- **Message capture** (record and replay): save the message stream of a failing run, then replay it into the component with a controlled clock to reproduce the failure deterministically (software side).
- **Dump on failure:** on a test failure, print the recorder history, pending queues, and component state, which converts "timeout" into an actionable report.

```python
@pytest.fixture
def recorder_dump(request):
    rec = MessageRecorder()
    yield rec
    if request.node.rep_call.failed:                     # requires a pytest_runtest_makereport hook storing rep_call
        print("\n--- recorded messages ---")
        for t, m in zip(rec.timestamps(), rec.messages()):
            print(f"{t:.4f}  {m}")
```

```python
# conftest.py: expose the call-phase report to fixtures
import pytest

@pytest.hookimpl(tryfirst=True, hookwrapper=True)
def pytest_runtest_makereport(item, call):
    outcome = yield
    rep = outcome.get_result()
    setattr(item, "rep_" + rep.when, rep)
```

### Strategy 15: Robotics-Specific Considerations

| Concern | Guidance |
| --- | --- |
| **Sensor streams at rate** | Publish scripted streams at the nominal rate under a fake clock; verify the consumer handles the rate, gaps, and bursts |
| **Time synchronization of multiple sensors** | Test association logic with skewed and jittered timestamps; verify behavior when one stream stalls |
| **Coordinate frame and transform availability** | Verify handling when a needed transform is not yet available or is stale (wait, extrapolate, or reject, per specification) |
| **Control loops fed by messages** | Verify use of the latest valid setpoint, behavior on setpoint timeout (hold, zero, safe stop), and rate-limiting |
| **Safety and heartbeat signals** | Verify that loss of a heartbeat drives the system to a safe state within the specified reaction time; this timing needs on-target measurement, not only a fake clock |
| **Lifecycle and startup order** | Verify the system behaves correctly regardless of node startup order and when a node restarts mid-operation |
| **Simulation in the loop** | Prefer lockstep simulation where the test advances simulated time; monitor real-time factor if running in real time |
| **Hardware in the loop** | Add precondition checks and baseline reset; separate rig failures from software failures |

### Common Patterns by Problem

| Problem | First-Choice Technique | Supporting Techniques |
| --- | --- | --- |
| Result arrives later | Future, event, or condition wait with timeout | Message recorder |
| Message lost at startup | Readiness handshake | Durable or latched QoS (verified) |
| Logic buried in callbacks | Extract pure handler; unit test directly | Thin adapter layer |
| Timer or timeout logic | Fake scheduler and clock | Boundary-value tests |
| Unordered arrival | Multiset and per-channel order assertions | Manual bus with controlled delivery |
| Duplicates | Idempotency tests with repeated IDs | Sequence-number checks |
| "Nothing should happen" | Quiescence or virtual-time window | Bounded observation window with stated rationale |
| Overload | Bounded queue tests and counters | Slow-consumer injection |
| Crash or hang in callbacks | Timeouts, error capture in background tasks | Sanitizers, stress |
| Interface drift between teams | Schema and contract tests | Message round-trip tests |
| Rare interleavings | Manual bus exploration, seeded fault injection | Property-based sequences |
| Failure seen in the field | Record and replay with controlled clock | Minimized regression recording |

### Worked Example: Testing a Command Gateway Node

**Specification.** A gateway node receives velocity commands on `cmd_in`, validates them, and republishes valid commands to `cmd_out`. Commands exceeding the speed limit are clamped. A command older than 200 ms (by its timestamp) is dropped and counted. If no valid command arrives for 500 ms, the node publishes a zero-velocity command once and sets a `watchdog_tripped` flag. Duplicate sequence numbers are ignored.

**Design for testability.** The node's logic is a class `GatewayLogic` taking a clock and an output callback. A thin adapter wires it to the middleware.

```python
# gateway.py
class GatewayLogic:
    def __init__(self, clock, publish, v_limit=1.0, max_age=0.2, watchdog=0.5):
        self.clock, self.publish = clock, publish
        self.v_limit, self.max_age, self.watchdog = v_limit, max_age, watchdog
        self.last_valid_t = clock.now()
        self.last_seq = None
        self.dropped_stale = 0
        self.watchdog_tripped = False
        self._zero_sent = False

    def on_cmd(self, seq, stamp, velocity):
        now = self.clock.now()
        if seq == self.last_seq:
            return                                        # duplicate
        self.last_seq = seq
        if now - stamp > self.max_age:
            self.dropped_stale += 1
            return
        v = max(-self.v_limit, min(self.v_limit, velocity))
        self.last_valid_t = now
        self.watchdog_tripped = False
        self._zero_sent = False
        self.publish(v)

    def tick(self):                                       # called periodically by the adapter
        if self.clock.now() - self.last_valid_t > self.watchdog and not self._zero_sent:
            self.watchdog_tripped = True
            self._zero_sent = True
            self.publish(0.0)
```

```python
# test_gateway.py
import pytest
from gateway import GatewayLogic

class FakeClock:
    def __init__(self): self.t = 0.0
    def now(self): return self.t
    def advance(self, dt): self.t += dt

@pytest.fixture
def setup():
    clock, out = FakeClock(), []
    gw = GatewayLogic(clock, out.append)
    return clock, out, gw

def test_valid_command_is_forwarded(setup):
    clock, out, gw = setup
    gw.on_cmd(seq=1, stamp=clock.now(), velocity=0.5)
    assert out == [0.5]

def test_overspeed_is_clamped(setup):
    clock, out, gw = setup
    gw.on_cmd(seq=1, stamp=clock.now(), velocity=5.0)
    assert out == [1.0]

def test_stale_command_dropped_and_counted(setup):
    clock, out, gw = setup
    clock.advance(1.0)
    gw.on_cmd(seq=1, stamp=0.79, velocity=0.5)            # age 0.21 s > 0.2 s
    assert out == [] and gw.dropped_stale == 1

def test_duplicate_sequence_ignored(setup):
    clock, out, gw = setup
    gw.on_cmd(seq=7, stamp=clock.now(), velocity=0.3)
    gw.on_cmd(seq=7, stamp=clock.now(), velocity=0.3)
    assert out == [0.3]

def test_watchdog_publishes_zero_once_after_silence(setup):
    clock, out, gw = setup
    gw.on_cmd(seq=1, stamp=clock.now(), velocity=0.5)
    clock.advance(0.499); gw.tick()
    assert gw.watchdog_tripped is False                   # boundary: still within 500 ms
    clock.advance(0.002); gw.tick()
    assert gw.watchdog_tripped is True and out[-1] == 0.0
    n = len(out)
    clock.advance(1.0); gw.tick()
    assert len(out) == n                                  # zero published only once

def test_new_valid_command_clears_watchdog(setup):
    clock, out, gw = setup
    clock.advance(1.0); gw.tick()                         # trips watchdog
    gw.on_cmd(seq=2, stamp=clock.now(), velocity=0.4)
    assert gw.watchdog_tripped is False and out[-1] == 0.4
```

All six tests run instantly and deterministically with no middleware and no sleeping. The thin adapter is then covered by a small integration test with the real middleware:

```python
def test_gateway_node_forwards_over_real_middleware(isolated_domain, running_gateway):
    client = Client(domain=isolated_domain)
    out = MessageRecorder()
    client.subscribe("cmd_out", out)
    wait_for_subscribers(client.publisher("cmd_in"), 1, timeout=5.0)

    client.publish("cmd_in", {"seq": 1, "stamp": client.now(), "velocity": 0.5})
    msg = out.wait_for(lambda m: True, timeout=3.0)
    assert msg["velocity"] == pytest.approx(0.5)
```

What remains outside these tests: the real-time latency from `cmd_in` arrival to `cmd_out` publication, and the reaction time of the watchdog on the real target. If those are safety-relevant, they need on-target measurement with tail-aware statistics and independent verification, since a fake clock cannot prove them.

### CI Practices

- **Blocking gate:** unit and component tests with fake clocks, in-memory buses, and seeded randomness. They are fast and deterministic.
- **Integration job:** real-middleware tests with isolated namespaces, readiness handshakes, and pinned middleware version. Run them in containers or dedicated runners with a fixed configuration.
- **Per-test and per-job timeouts**, so a lost message cannot hang the pipeline (for example, `pytest-timeout`, CTest `TIMEOUT`).
- **Randomized order with a logged seed**, and a periodic repeat run (for example, nightly) to estimate flake rates.
- **Sanitizer jobs** (thread, address/undefined) for components with concurrency.
- **Separate infrastructure failures** (middleware failed to start, simulator real-time factor too low, rig unhealthy) from software failures in reporting.
- **Artifacts on failure:** upload message recordings, logs, and counters.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Fixed `sleep` before asserting | Slow or flaky tests | Condition waits, futures, events with timeouts |
| Publishing before the subscriber is connected | Intermittently lost messages | Readiness handshake; verified QoS |
| No timeout on a wait | Hung CI on a missing message | Timeout on every blocking call; global timeout |
| Asserting cross-channel order | Spurious failures | Per-channel order and multiset comparison |
| Asserting absence with a short real-time window | Late messages missed | Quiescence or virtual time; justify the window |
| Swallowed exceptions in callbacks or tasks | False passes | Capture and re-raise background errors |
| Leaked nodes, threads, or subscriptions | Pollution of later tests | Fixtures with `finally` teardown; unique namespaces |
| Shared topic names across parallel tests | Cross-test interference | Per-test or per-worker domains and prefixes |
| Business logic inside middleware callbacks | Hard to test without transport | Extract pure handlers; thin adapters |
| Real clock inside timeout logic | Slow, boundary-untestable tests | Injected clock and scheduler |
| Using only a single-threaded test executor | Races missed | Test with production executor configuration; use race detectors |
| Ignoring duplicates and loss | Fragile production behavior | Idempotency tests and fault injection |
| Unbounded queues | Memory growth, stale actions | Bounded queues with explicit policy and counters |
| Assuming middleware defaults are stable | Behavior changes on upgrade | Pin versions; test QoS and schemas explicitly |
| Fake-clock tests treated as real-time proof | Timing defects reach the field | Measure latency and jitter on the target separately |
| Message loops between components | Message storms | Step limits in test buses; rate limiting in design |

**Note:** Timeout values, repeat counts, window sizes, and tool options in this reference are illustrative starting points. Appropriate values depend on the system, hardware, and risk level. Middleware behavior (discovery, QoS, executors) and testing-library APIs vary by implementation, version, and platform, so verify them against the documentation of the versions you use.

**Conclusion**

Testing asynchronous and message-driven code comes down to controlling when results are observed and what is allowed to vary. Keep decision logic in pure handlers and state machines that can be tested with direct calls. Replace real transports with deterministic in-memory or manually pumped buses for component tests, and inject clocks and schedulers so timeouts and periodic behavior are tested instantly and exactly. When real asynchrony is unavoidable, synchronize on events, futures, and readiness handshakes with bounded timeouts, never on fixed sleeps. Assert only the ordering and delivery guarantees the system provides, compare everything else as multisets, and test duplication, loss, delay, backpressure, and disconnects explicitly with seeded fault injection. Use real middleware sparingly in isolated, version-pinned integration tests for the properties only it exhibits, and measure real-time latency separately on the target. Throughout, instrument components with counters, correlation identifiers, and recordings so that every asynchronous failure is observable and reproducible.

**Related Topics**

- Testing timing dependent and nondeterministic behavior
- Flaky test diagnosis and management
- ROS 2 testing with launch-based integration tests
- Contract testing and message schema evolution
- Record-and-replay infrastructure for sensor streams
- Deterministic and lockstep simulation for distributed robotic systems
- Model-based and stateful property testing for protocols
- Concurrency testing with ThreadSanitizer and systematic schedule exploration
- Fault injection and chaos engineering for messaging systems
- Quality of Service configuration and verification in publish/subscribe middleware
- Observability: tracing, metrics, and structured logging for distributed nodes
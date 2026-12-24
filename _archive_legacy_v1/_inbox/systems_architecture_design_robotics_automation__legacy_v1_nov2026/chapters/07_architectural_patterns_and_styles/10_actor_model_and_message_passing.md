## Actor Model and Message Passing


### Overview

The **Actor Model** is a model of concurrent computation in which the fundamental unit is the **actor**: an isolated entity that owns private state, processes messages one at a time, and interacts with other actors exclusively by sending asynchronous messages. There is no shared mutable state between actors and no locks in application code; coordination emerges from message exchange.

The model was introduced by Carl Hewitt, Peter Bishop, and Richard Steiger in 1973 and later formalized by Gul Agha. It is realized in languages and runtimes such as Erlang/OTP, Elixir, Akka (Scala/Java), Akka.NET, Orleans (virtual actors), Ray (actors for distributed Python), and libraries such as CAF (C++ Actor Framework). Robotics-related uses include distributed fleet coordination, fault-tolerant supervision of device drivers, and concurrent perception/planning pipelines.

**Key Points**

- An actor performs three fundamental operations in response to a message: **send** messages to known actors, **create** new actors, and **designate the behavior** used for the next message.
- Each actor has a **mailbox** (queue) and processes exactly one message at a time, so its internal state needs no synchronization.
- Communication is **asynchronous** and, in the classical model, **at-most-once with no ordering guarantee between different senders**. Concrete runtimes add guarantees (for example, per-sender-receiver ordering in many implementations; this varies by framework and transport).
- **Location transparency** lets an actor address refer to a local or remote actor with the same API.
- **Supervision** (Erlang/Akka "let it crash") isolates faults and defines recovery policies.

### Core Concepts and Terminology

| Term | Definition |
| --- | --- |
| **Actor** | Concurrent entity with private state, a mailbox, and a behavior function. |
| **Address / ActorRef / PID** | Opaque handle used to send messages to an actor. Possession of an address is the capability to message it. |
| **Message** | Immutable data sent asynchronously between actors. |
| **Mailbox** | FIFO (or prioritized) queue holding pending messages for an actor. |
| **Behavior** | Function mapping (current state, message) to (effects, next behavior). |
| **Supervisor** | Actor responsible for monitoring child actors and applying a restart policy on failure. |
| **Dispatcher / Scheduler** | Runtime component that maps actors onto OS threads or cores. |
| **Location transparency** | Addressing scheme that hides whether the receiver is local or remote. |
| **Ask / Request-Reply** | Pattern layered on tell-only messaging: the request carries a reply-to address. |
| **Tell / Fire-and-forget** | One-way asynchronous send with no built-in response. |

### Formal View

An actor system can be described as a configuration of actors and in-flight messages. When actor $a$ with behavior $b$ receives message $m$, the behavior computes:

$$b(m) \rightarrow (S, C, b')$$

where $S$ is the set of messages sent, $C$ is the set of actors created, and $b'$ is the replacement behavior for the next message. Because each actor processes one message at a time, the transition of a single actor is sequential, while concurrency arises across actors.

The classical model provides a **fairness** property: every sent message is eventually delivered (assuming no failure). Real systems relax this through bounded mailboxes, message dropping, and network partitions [Inference: exact delivery semantics depend on the runtime and transport].

### Structural View

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 420" width="780" height="420" font-family="sans-serif" font-size="13">
<title>Actor System with Supervision Hierarchy (svg_diagram)</title>
<text x="390" y="24" text-anchor="middle" font-size="16" font-weight="bold">Actor System Structure (svg_diagram)</text>
<rect x="300" y="45" width="180" height="55" rx="8" fill="#fde68a" stroke="#b45309" stroke-width="2" />
<text x="390" y="68" text-anchor="middle" font-weight="bold">Root Supervisor</text>
<text x="390" y="87" text-anchor="middle">restart policy</text>
<rect x="90" y="160" width="180" height="55" rx="8" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="180" y="183" text-anchor="middle" font-weight="bold">Perception Supervisor</text>
<text x="180" y="202" text-anchor="middle">child management</text>
<rect x="510" y="160" width="180" height="55" rx="8" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="600" y="183" text-anchor="middle" font-weight="bold">Motion Supervisor</text>
<text x="600" y="202" text-anchor="middle">child management</text>
<rect x="30" y="290" width="130" height="50" rx="8" fill="#dcfce7" stroke="#15803d" />
<text x="95" y="312" text-anchor="middle" font-weight="bold">LidarActor</text>
<text x="95" y="330" text-anchor="middle">mailbox + state</text>
<rect x="200" y="290" width="130" height="50" rx="8" fill="#dcfce7" stroke="#15803d" />
<text x="265" y="312" text-anchor="middle" font-weight="bold">CameraActor</text>
<text x="265" y="330" text-anchor="middle">mailbox + state</text>
<rect x="450" y="290" width="130" height="50" rx="8" fill="#dcfce7" stroke="#15803d" />
<text x="515" y="312" text-anchor="middle" font-weight="bold">PlannerActor</text>
<text x="515" y="330" text-anchor="middle">mailbox + state</text>
<rect x="620" y="290" width="130" height="50" rx="8" fill="#dcfce7" stroke="#15803d" />
<text x="685" y="312" text-anchor="middle" font-weight="bold">DriveActor</text>
<text x="685" y="330" text-anchor="middle">mailbox + state</text>
<line x1="360" y1="100" x2="200" y2="160" stroke="#334155" stroke-width="2" />
<line x1="420" y1="100" x2="580" y2="160" stroke="#334155" stroke-width="2" />
<line x1="150" y1="215" x2="110" y2="290" stroke="#334155" stroke-width="2" />
<line x1="210" y1="215" x2="250" y2="290" stroke="#334155" stroke-width="2" />
<line x1="570" y1="215" x2="530" y2="290" stroke="#334155" stroke-width="2" />
<line x1="630" y1="215" x2="670" y2="290" stroke="#334155" stroke-width="2" />
<path d="M330 315 L450 315" stroke="#dc2626" stroke-width="2" stroke-dasharray="6 4" fill="none" />
<text x="390" y="308" text-anchor="middle" fill="#dc2626">messages</text>
<path d="M580 315 L620 315" stroke="#dc2626" stroke-width="2" stroke-dasharray="6 4" fill="none" />

<text x="390" y="390" text-anchor="middle" font-style="italic">Solid lines: supervision. Dashed lines: asynchronous message flow.</text>

</svg>

### Actor Anatomy and Message Processing Cycle

```mermaid
sequenceDiagram
    participant S as Sender Actor
    participant M as Receiver Mailbox
    participant R as Receiver Actor
    participant D as Dispatcher
    S->>M: tell(message)
    Note over S: Sender continues immediately
    D->>R: schedule when mailbox non-empty
    R->>M: dequeue next message
    R->>R: run behavior(state, message)
    R-->>S: optional reply via reply-to address
    R->>R: update state / become(newBehavior)
```

The processing cycle:

1. A sender enqueues a message in the receiver's mailbox and continues without waiting.
2. The dispatcher schedules the actor on a worker thread when the mailbox is non-empty.
3. The actor dequeues one message and executes its behavior to completion.
4. The behavior may update private state, send messages, spawn actors, or change behavior.
5. The actor yields, and the dispatcher may run it later on a different thread. Because only one thread executes an actor at a time, private state is safe without locks.

### Message Passing Semantics

**Delivery guarantees**

| Guarantee | Meaning | Typical Realization |
| --- | --- | --- |
| **At-most-once** | Message delivered zero or one time; may be lost. | Default in most actor runtimes and remote transports. |
| **At-least-once** | Delivered one or more times; duplicates possible. | Sender retries with acknowledgments; receiver must be idempotent. |
| **Exactly-once (effective)** | Duplicates are detected and discarded. | At-least-once plus deduplication via message IDs or persistence. |

**Ordering**

- Many runtimes guarantee that messages from one sender to one receiver arrive in send order. There is generally **no** global ordering across multiple senders.
- Do not assume ordering across different receivers or through intermediaries.

**Message design rules**

- Messages must be **immutable** (or deep-copied) so that sender and receiver never share mutable memory.
- Prefer **small, self-describing, versioned** messages. Include correlation IDs for request/reply matching.
- For large payloads (point clouds, images), send a **reference or handle** to shared immutable storage rather than copying the payload repeatedly [Inference: the best threshold depends on payload size and transport].

### Communication Patterns

| Pattern | Description | Robotics Example |
| --- | --- | --- |
| **Tell (fire-and-forget)** | One-way send. | Publish a wheel-velocity command. |
| **Ask (request-reply)** | Message carries a reply-to address; response is a future or a message. | Query a battery actor for state of charge. |
| **Forward** | Relay a message while preserving the original sender. | Router actor forwards commands to the right arm controller. |
| **Pipe-to** | Deliver an asynchronous result back to self as a message. | Result of a blocking path-planning call returns to the mission actor. |
| **Publish/Subscribe** | Event-stream or topic actor fans messages out to subscribers. | Telemetry stream to logging and dashboard actors. |
| **Scatter-Gather** | Broadcast a request and aggregate replies. | Multi-robot bidding for a task. |
| **Aggregator / Router** | Route by key, round-robin, or consistent hashing. | Distribute detection jobs across worker actors. |
| **Finite state machine actor** | Behavior changes with state via `become`. | Gripper: `Open`, `Closing`, `Holding`, `Fault`. |

### Fault Tolerance and Supervision

The actor model treats failure as a normal event. Actors are arranged in a **supervision tree** in which a parent monitors its children. When a child throws an unhandled error, the supervisor applies a **strategy**:

| Strategy | Behavior | Use When |
| --- | --- | --- |
| **Restart** | Replace the failed actor with a fresh instance, resetting state. | Transient faults, corrupted state. |
| **Resume** | Continue with existing state, discarding the failed message. | Benign, recoverable errors. |
| **Stop** | Terminate the child permanently. | Unrecoverable or no-longer-needed actors. |
| **Escalate** | Pass the failure to the supervisor's own parent. | Supervisor cannot decide locally. |

Erlang/OTP additionally defines `one_for_one`, `one_for_all`, and `rest_for_one` restart scopes for sibling groups. Restart intensity limits (for example, N restarts in T seconds) prevent infinite restart loops.

**Robotics considerations**

- A restarted driver actor must **re-establish hardware state** (re-home a joint, reopen a serial port) in its initialization; do not assume the hardware is in its prior state.
- Keep **safety-critical functions** (emergency stop, torque limits, watchdogs) outside supervision-dependent paths, for instance in a dedicated safety controller or independently certified component. "Let it crash" is a software-reliability strategy and is not a substitute for functional-safety design.

### Practical Example: Actors in Python (asyncio)

The example below builds a minimal actor runtime using `asyncio` queues, with a supervisor that restarts a failing sensor actor. It illustrates the mailbox, the one-message-at-a-time guarantee, request/reply, and supervision.

**Example**

`actors.py`

```python
import asyncio
import logging
from dataclasses import dataclass
from typing import Any, Optional

logging.basicConfig(level=logging.INFO, format="%(name)s: %(message)s")


@dataclass(frozen=True)
class Envelope:
    payload: Any
    reply_to: Optional["Actor"] = None


class Actor:
    def __init__(self, name: str, mailbox_size: int = 100) -> None:
        self.name = name
        self.mailbox: asyncio.Queue[Envelope] = asyncio.Queue(maxsize=mailbox_size)
        self.log = logging.getLogger(name)
        self._task: Optional[asyncio.Task] = None

    async def tell(self, payload: Any, reply_to: Optional["Actor"] = None) -> None:
        await self.mailbox.put(Envelope(payload, reply_to))

    def start(self) -> asyncio.Task:
        self._task = asyncio.create_task(self._run())
        return self._task

    async def _run(self) -> None:
        # One message at a time: state needs no locks.
        while True:
            env = await self.mailbox.get()
            await self.receive(env)

    async def receive(self, env: Envelope) -> None:
        raise NotImplementedError

    def stop(self) -> None:
        if self._task:
            self._task.cancel()


@dataclass(frozen=True)
class Read:
    pass


@dataclass(frozen=True)
class Reading:
    value: float


class SensorActor(Actor):
    def __init__(self, name: str) -> None:
        super().__init__(name)
        self.count = 0  # private state

    async def receive(self, env: Envelope) -> None:
        if isinstance(env.payload, Read):
            self.count += 1
            if self.count == 3:
                raise RuntimeError("simulated sensor fault")
            if env.reply_to:
                await env.reply_to.tell(Reading(20.0 + self.count))


class Collector(Actor):
    def __init__(self, name: str) -> None:
        super().__init__(name)
        self.readings: list[float] = []

    async def receive(self, env: Envelope) -> None:
        if isinstance(env.payload, Reading):
            self.readings.append(env.payload.value)
            self.log.info("received %s", env.payload.value)


class Supervisor:
    """Restarts a child actor when its task fails (one_for_one)."""

    def __init__(self, factory, max_restarts: int = 3) -> None:
        self.factory = factory
        self.max_restarts = max_restarts
        self.restarts = 0
        self.child: Actor = factory()

    async def run(self) -> None:
        while True:
            task = self.child.start()
            try:
                await task
            except asyncio.CancelledError:
                return
            except Exception as exc:
                self.restarts += 1
                logging.getLogger("supervisor").warning(
                    "child failed (%s); restart %d", exc, self.restarts
                )
                if self.restarts > self.max_restarts:
                    logging.getLogger("supervisor").error("restart limit reached")
                    return
                # Fresh instance, fresh state. Re-create mailbox to drop poison message state.
                self.child = self.factory()


async def main() -> None:
    collector = Collector("collector")
    collector.start()

    supervisor = Supervisor(lambda: SensorActor("sensor"))
    sup_task = asyncio.create_task(supervisor.run())
    await asyncio.sleep(0)  # let the supervisor start the child

    for _ in range(5):
        await supervisor.child.tell(Read(), reply_to=collector)
        await asyncio.sleep(0.05)

    await asyncio.sleep(0.2)
    print("collected:", collector.readings)
    supervisor.child.stop()
    collector.stop()
    sup_task.cancel()


asyncio.run(main())
```

**Output**

The exact output can vary with scheduling; a representative run:

```text
collector: received 21.0
collector: received 22.0
supervisor: child failed (simulated sensor fault); restart 1
collector: received 21.0
collector: received 22.0
collected: [21.0, 22.0, 21.0, 22.0]
```

**Notes on the example**

- The `count` counter is only touched inside `receive`, which runs sequentially, so no lock is required.
- After the fault, the restarted actor starts with `count = 0`, demonstrating state reset on restart. Messages queued to the failed instance's mailbox are lost in this minimal design; production runtimes offer configurable policies for mailbox retention.
- This is an illustrative teaching runtime. It lacks remote transport, backpressure policies beyond a bounded queue, and message-loss guarantees.

### Actor Runtime Frameworks

| Framework | Language | Notable Traits |
| --- | --- | --- |
| **Erlang/OTP** | Erlang | Lightweight processes, preemptive scheduling, supervision trees, hot code upgrade, mature distribution. |
| **Elixir** | Elixir (BEAM) | OTP semantics with modern syntax and tooling. |
| **Akka / Akka Typed** | Scala, Java | Typed actors, cluster, persistence, streams. Licensing has changed across versions; check current terms. |
| **Apache Pekko** | Scala, Java | Open-source fork of Akka 2.6.x lineage. |
| **Akka.NET / Proto.Actor** | C#/.NET, multi-language | Actor runtimes for .NET and polyglot use. |
| **Microsoft Orleans** | C#/.NET | Virtual actors (grains) with automatic activation and placement. |
| **CAF** | C++ | Native, high-performance actors suitable for embedded and systems work. |
| **Ray Actors** | Python | Stateful remote workers for distributed compute. |

Feature sets and licensing vary by version and should be verified against current documentation [Unverified].

### Actor Model vs. Related Concurrency Models

| Model | Coordination | Shared State | Failure Handling | Typical Fit |
| --- | --- | --- | --- | --- |
| **Actors** | Async messages to named mailboxes | None | Supervision hierarchy | Distributed, fault-tolerant, stateful services |
| **CSP (Go channels, Occam)** | Synchronous or buffered channels between anonymous processes | None | Application-defined | Pipelines, fine-grained concurrency |
| **Threads + locks** | Mutexes, condition variables | Shared | Application-defined | Low-level, performance-critical sections |
| **Software Transactional Memory** | Atomic transactions | Shared, managed | Retry/abort | Composable in-memory concurrency |
| **Publish/subscribe (topics)** | Decoupled topic streams | None | Broker-dependent | Sensor and telemetry data flow |

**Actors vs. CSP.** In CSP, the **channel** is the named entity and processes are anonymous; in the actor model, the **actor** is named and its mailbox is implicit. Channels are typically synchronous (rendezvous) or explicitly buffered, while actor sends are asynchronous with an unbounded or bounded mailbox.

**Actors vs. ROS 2 nodes.** ROS 2 nodes communicating over topics, services, and actions resemble actors in that they are isolated processes exchanging messages. However, ROS 2 topics are anonymous many-to-many channels with quality-of-service policies over DDS, and ROS 2 does not natively provide actor-style supervision trees; lifecycle nodes and launch-file respawn cover only part of that need. The analogy is useful but not exact.

### Robotics and Automation Applications

- **Fleet and swarm coordination.** Each robot or task is an actor; task allocation uses scatter-gather auctions; location transparency lets simulated and physical robots share code.
- **Device driver isolation.** Each sensor or actuator driver is an actor supervised for restart on communication faults, keeping a flaky USB or serial device from crashing the control application.
- **Perception pipelines.** Camera, preprocessing, detection, and tracking stages are actors connected by messages, with routers distributing frames to parallel workers.
- **Behavior and mission executives.** A finite-state-machine actor per mission or skill, using `become` to switch behavior.
- **Digital twins and simulation.** Each simulated entity is an actor; virtual actors (Orleans-style) activate entities on demand.
- **Industrial edge orchestration.** Protocol-gateway actors (OPC UA, Modbus) normalize device data into typed messages for downstream analytics actors.

### Real-Time, Performance, and Safety Considerations

- **Not inherently hard real-time.** General actor runtimes use dynamic scheduling, garbage collection (in managed languages), and unbounded queues; these introduce latency variance. Hard real-time control loops (kHz-rate servo control) are typically kept in a dedicated real-time thread, RTOS task, or PLC, with actors handling supervisory and coordination layers [Inference].
- **Mailbox growth and backpressure.** A fast producer and slow consumer cause unbounded mailbox growth. Use bounded mailboxes, drop/latest-wins policies for sensor streams, or explicit demand signaling (reactive-streams style).
- **Priority and starvation.** Use priority mailboxes or separate actors for control-critical messages so telemetry bursts cannot delay commands.
- **Blocking calls.** Never block a dispatcher thread with synchronous I/O or long computation. Isolate blocking work on a dedicated dispatcher or thread pool.
- **Message-copy cost.** Serialization and copying for large sensor payloads can dominate; use shared immutable buffers or handles where the runtime permits. Overhead depends on payload size and hardware and should be benchmarked [Unverified].
- **Time semantics.** Timestamp messages at the source; do not infer sensing time from delivery time.

### Design Guidelines

1. **Model actors around ownership of state**, not around functions. Each piece of mutable state has exactly one owning actor.
2. **Keep behaviors short and non-blocking.** Delegate long work to child actors or futures and pipe the result back.
3. **Make messages immutable, small, and versioned.** Include correlation IDs and timestamps.
4. **Design for idempotency** wherever at-least-once delivery or retries are used.
5. **Prefer tell over ask.** Ask introduces timeouts and coupling; use it at system boundaries.
6. **Structure the supervision tree deliberately.** Place volatile, failure-prone actors (hardware drivers) under dedicated supervisors with restart intensity limits.
7. **Define a protocol per actor pair** (typed messages, expected replies, error replies). Typed actor APIs catch protocol mismatches at compile time.
8. **Add observability.** Trace message flows, expose mailbox depth, and log restarts.

### Anti-Patterns and Pitfalls

- **Shared mutable state via references.** Passing mutable objects in messages reintroduces data races.
- **Blocking inside `receive`.** Starves the dispatcher and can stall unrelated actors.
- **Ask everywhere.** Turning actors into synchronous RPC endpoints creates deadlock-prone waiting chains and hides backpressure.
- **Unbounded mailboxes on sensor streams.** Memory growth and increasing staleness of data.
- **God actor.** One actor handling all messages becomes a sequential bottleneck and a single point of failure.
- **Ignoring message loss.** Assuming reliable delivery over remote transports.
- **Actor per tiny task.** While actors are lightweight in some runtimes, excessive fine-grained actors add scheduling and messaging overhead; the appropriate granularity is runtime-dependent [Inference].
- **Relying on global ordering.** Only per-sender-receiver ordering is commonly provided.
- **Using supervision as safety.** Restart logic does not replace certified safety functions.

### Quality Attribute Analysis

| Quality Attribute | Effect | Notes |
| --- | --- | --- |
| **Concurrency / Scalability** | Strongly positive | No locks in application code; actors distribute across cores and nodes. |
| **Fault tolerance** | Strongly positive | Supervision and isolation contain failures. |
| **Modifiability** | Positive | Behavior is encapsulated behind message protocols. |
| **Location transparency** | Positive | Same code for local and remote deployment, though network failure modes still exist. |
| **Testability** | Positive to mixed | Actors are testable via message probes; asynchronous timing complicates assertions. |
| **Debuggability** | Negative to mixed | Non-deterministic interleavings and distributed traces are harder to reason about. |
| **Latency predictability** | Mixed to negative | Scheduling and queueing add variance. |
| **Simplicity** | Mixed | Simple per actor, complex in aggregate protocol design. |

**Conclusion**

The Actor Model and message passing provide a disciplined way to build concurrent, distributed, and fault-tolerant systems: each actor owns its state, communicates through immutable asynchronous messages, and is supervised by a parent that defines recovery. In robotics and automation, the model fits fleet coordination, device-driver isolation, perception pipelines, and mission executives, particularly at the supervisory layer above hard real-time control. Success depends on careful protocol design, backpressure handling, explicit delivery-guarantee assumptions, and keeping safety-critical and hard real-time functions outside the reach of best-effort actor scheduling.

**Related Topics**

- Communicating Sequential Processes (CSP) and Channel-Based Concurrency
- Publish/Subscribe and Event-Driven Architecture
- Supervision Trees and Erlang/OTP Design Principles
- Reactive Streams and Backpressure Management
- Event Sourcing and CQRS with Persistent Actors
- Cluster Sharding and Virtual Actors (Orleans Grains)
- ROS 2 Node Communication, DDS, and Quality-of-Service Policies
- Real-Time Scheduling and Hard Real-Time Control Loops
- Idempotency, Retries, and Delivery Guarantees in Distributed Systems
- Functional Safety Architecture for Robotic Systems
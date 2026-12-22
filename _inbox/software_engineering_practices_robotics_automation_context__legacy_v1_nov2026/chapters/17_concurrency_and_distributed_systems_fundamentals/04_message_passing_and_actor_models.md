## Message Passing and Actor Models


Robotic and automation software is a collection of cooperating components: sensor drivers, state estimators, planners, motion controllers, safety monitors, and fleet coordinators. Each runs at its own rate, often on its own thread, process, or machine. **Message passing** is a way to coordinate them without shared mutable memory. Components own their state privately and interact only by sending immutable messages. The **actor model** is a formal and practical extension of this idea in which every concurrent entity is an *actor* with a private state, an address, and a mailbox, and processes one message at a time.

This reference covers the theory, delivery semantics, core patterns, working code in several languages, supervision and fault tolerance, backpressure mathematics, robotics-specific usage (ROS 2 and real-time loops), distributed operation, testing, and pitfalls.

**Key Points**

- Message passing replaces *shared state guarded by locks* with *private state updated by messages*. Data races on actor-private state are avoided by construction, but higher-level race conditions in the message protocol remain possible.
- An actor has three capabilities: send messages to known addresses, create new actors, and choose how it handles the next message.
- Mailboxes are queues, and queues need bounds. An unbounded mailbox is a memory leak waiting for a slow consumer.
- Network and process boundaries make delivery uncertain, so design protocols around at-least-once delivery with idempotent handlers, plus timeouts, rather than assuming exactly-once delivery.
- Supervision ("let it crash") turns failure handling into a structural concern, separate from business logic.
- Behavior described here may vary by runtime, library version, operating system, and middleware configuration. Verify guarantees against the documentation of the specific system you use.

---

### Foundations

#### Shared Memory vs. Message Passing

| Aspect | Shared memory with locks | Message passing |
| --- | --- | --- |
| Communication | Reading and writing common variables | Sending and receiving discrete messages |
| Synchronization | Explicit (mutexes, atomics, condition variables) | Implicit in queue semantics |
| Failure modes | Data races, deadlocks from lock cycles | Mailbox overflow, lost or duplicated messages, protocol-level deadlocks |
| Coupling | Tight (shared layout, shared lifetime) | Loose (contract is the message schema) |
| Scaling across machines | Requires a different mechanism | Same programming model works locally and remotely |
| Typical cost | Low latency on one machine | Copy or serialization overhead, queueing delay |

A **data race** is an unsynchronized conflicting access to the same memory location by two threads, at least one being a write. A **deadlock** is a state where threads wait on each other forever. Message passing reduces the first by eliminating shared mutable memory, but it does not remove the second, since actors can also wait on each other.

#### Core Vocabulary

| Term | Meaning |
| --- | --- |
| Message | An immutable unit of data sent from one entity to another |
| Channel | A conduit carrying messages, often typed, with no identity of its own beyond its endpoints |
| Mailbox | A queue owned by a single receiver |
| Actor | An entity with private state, a mailbox, an address, and a behavior function |
| Behavior | The function that decides what to do with the next message and may replace itself |
| Address (reference) | An unforgeable handle used to send messages to an actor |
| Supervisor | An actor responsible for starting, monitoring, and restarting child actors |
| Backpressure | A mechanism that slows producers when consumers cannot keep up |

#### Communication Styles

- **Synchronous (rendezvous)**: sender blocks until the receiver accepts the message. An unbuffered channel in Go or an Ada rendezvous behaves this way.
- **Asynchronous (buffered)**: sender enqueues and continues. This is the default actor model. The sender learns nothing about processing unless a reply is sent.
- **Point-to-point vs. publish/subscribe**: one receiver versus many receivers interested in a topic.
- **Fire-and-forget (`tell`) vs. request-reply (`ask`)**: request-reply is built from two asynchronous messages plus a correlation mechanism and a timeout.

---

### The Actor Model

#### Origin and Axioms

The actor model was introduced by Carl Hewitt and colleagues in 1973 as a model of computation for artificial intelligence research. Upon receiving a message, an actor can do three things, and only these:

1. Send a finite number of messages to actors whose addresses it knows.
2. Create a finite number of new actors.
3. Designate the behavior to be used for the next message it receives.

From these, the practical properties follow:

- **Encapsulation**: state is reachable only through messages.
- **Sequential processing per actor**: an actor handles one message at a time, so its state needs no locks.
- **Concurrency between actors**: many actors run in parallel, bounded by available scheduler threads or cores.
- **Location transparency**: an address may refer to a local or remote actor, so the sender's code does not change.
- **Asynchrony**: there is no global clock and no shared memory.

#### Anatomy of an Actor

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 330" width="720" height="330" role="img">
<title>Actor Anatomy (svg_diagram)</title>
<rect x="0" y="0" width="720" height="330" fill="#fafafa" />
<text x="360" y="26" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111111">Actor Anatomy (svg_diagram)</text>
<rect x="20" y="70" width="110" height="44" fill="#ffffff" stroke="#333333" stroke-width="2" rx="6" />
<text x="75" y="97" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Sender A</text>
<rect x="20" y="200" width="110" height="44" fill="#ffffff" stroke="#333333" stroke-width="2" rx="6" />
<text x="75" y="227" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Sender B</text>
<line x1="130" y1="92" x2="212" y2="148" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="130" y1="222" x2="212" y2="172" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<rect x="215" y="135" width="30" height="50" fill="#e8e8e8" stroke="#333333" stroke-width="2" />
<rect x="245" y="135" width="30" height="50" fill="#e8e8e8" stroke="#333333" stroke-width="2" />
<rect x="275" y="135" width="30" height="50" fill="#e8e8e8" stroke="#333333" stroke-width="2" />
<rect x="305" y="135" width="30" height="50" fill="#ffffff" stroke="#333333" stroke-width="2" />
<text x="275" y="210" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Mailbox (FIFO queue)</text>
<line x1="338" y1="160" x2="386" y2="160" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<rect x="390" y="60" width="180" height="200" fill="#ffffff" stroke="#333333" stroke-width="2" rx="8" />
<text x="480" y="82" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Actor</text>
<rect x="405" y="95" width="150" height="55" fill="#f2f2f2" stroke="#333333" stroke-width="1.5" rx="4" />
<text x="480" y="127" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Private state</text>
<rect x="405" y="170" width="150" height="55" fill="#f2f2f2" stroke="#333333" stroke-width="1.5" rx="4" />
<text x="480" y="202" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Behavior: receive(msg)</text>
<line x1="570" y1="125" x2="624" y2="110" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<rect x="626" y="88" width="84" height="44" fill="#ffffff" stroke="#333333" stroke-width="2" rx="6" />
<text x="668" y="115" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Other actor</text>
<line x1="570" y1="205" x2="624" y2="220" stroke="#333333" stroke-width="2" stroke-dasharray="6 4" marker-end="url(#arr)" />
<rect x="626" y="198" width="84" height="44" fill="#ffffff" stroke="#333333" stroke-width="2" rx="6" />
<text x="668" y="225" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Spawn child</text>
<text x="360" y="305" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Only messages cross the actor boundary. State is never shared. One message is processed at a time.</text>
</svg>

#### Actors vs. CSP

Communicating Sequential Processes (CSP), formalized by Tony Hoare, is the model behind Go's goroutines and channels and Clojure's `core.async`. It is often grouped with actors, but the two differ in important ways.

| Aspect | Actor model | CSP (Go-style channels) |
| --- | --- | --- |
| Identity | Actors have addresses, and messages go *to an actor* | Processes are anonymous, and messages go *to a channel* |
| Channels | Mailbox is implicit, one per actor | Channels are first-class values passed around |
| Default coupling | Asynchronous (mailbox buffering) | Synchronous rendezvous when unbuffered |
| Distribution | Location transparency is a core design goal | Channels are typically in-process only |
| Failure model | Supervision hierarchies (Erlang/OTP tradition) | Usually handled by the application (contexts, error channels) |
| Selective receive | Pattern matching on mailbox (Erlang) or typed behaviors | `select` over multiple channels |

In practice the models can emulate each other, so choose by ergonomics: actors for long-lived stateful entities and distributed systems, channels for pipelines and structured fan-out within one process.

---

### Message Design

#### Principles

1. **Immutable messages**: never mutate a message after sending it, so the sender and receiver cannot race on it.
2. **Self-contained messages**: include everything the receiver needs, so it does not have to query the sender's state.
3. **Small and versioned**: large payloads (point clouds, images) should be passed by reference (shared-memory handle or object-store key) with a small message carrying the reference. Include a schema version for evolution.
4. **Commands, events, and queries are different**: a *command* asks for something to happen ("MoveTo"), an *event* states that something happened ("GripperClosed"), and a *query* asks for current state. Naming them differently prevents confusion.
5. **Deadlines over endless waiting**: stale motion commands can be dangerous to execute late, so attach a time-to-live or deadline.

**Example (message envelope)**

```python
from dataclasses import dataclass, field
from typing import Any
import time
import uuid

@dataclass(frozen=True)
class Envelope:
    type: str                              # e.g. "MoveTo"
    payload: Any                           # immutable or treated as immutable
    sender: str
    msg_id: str = field(default_factory=lambda: uuid.uuid4().hex)
    correlation_id: str | None = None      # links a reply to its request
    schema_version: int = 1
    deadline_monotonic: float | None = None  # drop if handled after this time

    def expired(self) -> bool:
        return (self.deadline_monotonic is not None
                and time.monotonic() > self.deadline_monotonic)
```

A receiver calls `expired()` before acting, and drops or reports stale commands instead of executing them.

---

### Delivery Semantics and Ordering

#### Delivery Guarantees

| Guarantee | Meaning | Mechanism | Cost |
| --- | --- | --- | --- |
| At-most-once | Delivered zero or one times, may be lost | Send without acknowledgement | Cheapest, lossy |
| At-least-once | Delivered one or more times, may duplicate | Acknowledge and retry until acknowledged | Requires idempotent receivers |
| Exactly-once (effect) | Processed once in effect | At-least-once delivery plus deduplication, or transactional processing | Highest, requires durable state |

True exactly-once delivery over an unreliable network is not achievable in the general case, since a sender cannot distinguish a lost message from a lost acknowledgement. Systems that advertise "exactly-once" typically mean **effectively-once processing**: at-least-once delivery combined with idempotent or deduplicated handling.

#### Ordering

- Most actor runtimes guarantee ordering only for messages between a **single sender and a single receiver**. Messages from *different* senders may interleave arbitrarily, and a message relayed through an intermediary may arrive after a later direct message.
- Global ordering requires an explicit mechanism such as a single sequencer, logical clocks, or a consensus-based log.
- Retries can reorder messages even between one pair, so include sequence numbers where order matters.

The exact guarantees vary by runtime and transport. Check the documentation of the framework in use.

**Example (idempotent handler with deduplication)**

```python
class IdempotentReceiver:
    def __init__(self):
        self._seen: set[str] = set()

    def handle(self, msg_id: str, apply) -> bool:
        if msg_id in self._seen:
            return False            # duplicate: safely ignored
        apply()                     # perform the side effect
        self._seen.add(msg_id)      # in production, apply() and this record
        return True                 # must be persisted atomically (one transaction)
```

If the process crashes between `apply()` and recording the ID, the duplicate will be reprocessed. Durable systems therefore store the effect and the deduplication record in the same transaction.

---

### Messaging Patterns

| Pattern | Description | Robotics example |
| --- | --- | --- |
| Fire-and-forget (`tell`) | One-way notification | Logging a telemetry sample |
| Request-reply (`ask`) | Request with correlation ID and timeout | Query the arm's current joint state |
| Publish/subscribe | Topic-based one-to-many | Lidar scans consumed by SLAM, obstacle detector, and recorder |
| Pipeline | Stages connected by queues | Camera, rectification, detection, tracking |
| Fan-out / fan-in | Split work across workers, then aggregate | Parallel grasp-candidate scoring |
| Competing consumers | Many workers pull from one queue | Warehouse pick tasks assigned to idle robots |
| Scatter-gather | Broadcast a request, collect replies with a deadline | Fleet manager polling robots for bids |
| Saga / process manager | Long-running workflow coordinated by messages with compensation | Pick, transport, place, with rollback on failure |
| Event sourcing | State is derived from a log of events | Audit trail of every command issued to a robot |

#### Request-Reply Flow

```mermaid
sequenceDiagram
    participant P as Planner Actor
    participant A as Arm Actor
    P->>A: MoveTo(x, y, correlation_id=42, deadline)
    Note over A: Validate and start motion
    alt Completed before deadline
        A-->>P: MoveDone(correlation_id=42)
    else Deadline passes
        Note over P: Timeout fires
        P->>A: CancelMove(correlation_id=42)
        Note over P: Mark request failed and replan
    end
```

---

### Implementations

#### Actor from Scratch (Python `asyncio`)

**Example**

```python
import asyncio
from dataclasses import dataclass

STOP = object()  # sentinel message for graceful shutdown

class Actor:
    def __init__(self, mailbox_size: int = 100):
        self._mailbox: asyncio.Queue = asyncio.Queue(maxsize=mailbox_size)

    async def tell(self, msg) -> None:
        await self._mailbox.put(msg)        # suspends when the mailbox is full: backpressure

    async def ask(self, make_msg, timeout: float = 1.0):
        fut = asyncio.get_running_loop().create_future()
        await self.tell(make_msg(fut))
        return await asyncio.wait_for(fut, timeout)

    async def run(self) -> None:
        while True:
            msg = await self._mailbox.get()
            if msg is STOP:
                return
            await self.receive(msg)         # exceptions propagate: the actor "crashes"

    async def receive(self, msg) -> None:
        raise NotImplementedError

@dataclass(frozen=True)
class Discharge:
    amount: float

@dataclass(frozen=True)
class GetLevel:
    reply_to: asyncio.Future

class Battery(Actor):
    def __init__(self):
        super().__init__()
        self.level = 100.0                  # private state, touched only inside receive()

    async def receive(self, msg) -> None:
        match msg:
            case Discharge(amount):
                self.level = max(0.0, self.level - amount)
            case GetLevel(reply_to):
                reply_to.set_result(self.level)

async def main():
    battery = Battery()
    task = asyncio.create_task(battery.run())
    await asyncio.gather(*(battery.tell(Discharge(1.5)) for _ in range(10)))
    print(await battery.ask(GetLevel))
    await battery.tell(STOP)
    await task

asyncio.run(main())
```

**Output**



```
85.0
```

The `ask` helper embeds a `Future` in the message as a one-shot reply channel. Because `asyncio` is cooperatively scheduled on a single thread, the actor's state is safe as long as it is only mutated inside `receive`. With OS threads or multiple event loops, mailbox access needs thread-safe queues, and actors must not be called directly from other threads.

#### CSP-Style Worker Pool (Go)

**Example**

```go
package main

import (
	"context"
	"fmt"
	"sync"
	"time"
)

type Job struct{ ID int }
type Result struct{ ID, Worker int }

func worker(ctx context.Context, id int, jobs <-chan Job, out chan<- Result, wg *sync.WaitGroup) {
	defer wg.Done()
	for {
		select {
		case <-ctx.Done():
			return
		case j, ok := <-jobs:
			if !ok {
				return // channel closed: no more work
			}
			time.Sleep(10 * time.Millisecond) // simulate work
			out <- Result{ID: j.ID, Worker: id}
		}
	}
}

func main() {
	ctx, cancel := context.WithCancel(context.Background())
	defer cancel()

	jobs := make(chan Job, 4)    // bounded: senders block when full
	out := make(chan Result, 16) // large enough for all results in this demo
	var wg sync.WaitGroup

	for w := 1; w <= 3; w++ {
		wg.Add(1)
		go worker(ctx, w, jobs, out, &wg)
	}
	for i := 1; i <= 8; i++ {
		jobs <- Job{ID: i}
	}
	close(jobs)
	wg.Wait()
	close(out)

	for r := range out {
		fmt.Printf("job %d handled by worker %d\n", r.ID, r.Worker)
	}
}
```

**Output**



```
job 1 handled by worker 2
job 3 handled by worker 1
job 2 handled by worker 3
...
```

The order and worker assignment vary between runs. The bounded `jobs` channel gives natural backpressure, and `context` provides cancellation.

#### Typed Actor with Handle (Rust, `tokio`)

**Example**

```rust
use tokio::sync::{mpsc, oneshot};

enum Command {
    MoveTo { x: f64, y: f64, reply: oneshot::Sender<Result<(), String>> },
    GetPose { reply: oneshot::Sender<(f64, f64)> },
}

struct ArmActor {
    rx: mpsc::Receiver<Command>,
    pose: (f64, f64), // private state, owned exclusively by this task
}

impl ArmActor {
    async fn run(mut self) {
        while let Some(cmd) = self.rx.recv().await {
            match cmd {
                Command::MoveTo { x, y, reply } => {
                    if x.abs() > 1.0 || y.abs() > 1.0 {
                        let _ = reply.send(Err("target outside workspace".into()));
                    } else {
                        self.pose = (x, y);
                        let _ = reply.send(Ok(()));
                    }
                }
                Command::GetPose { reply } => {
                    let _ = reply.send(self.pose);
                }
            }
        }
        // All handles dropped: the channel closes and the actor stops.
    }
}

#[derive(Clone)]
pub struct ArmHandle {
    tx: mpsc::Sender<Command>,
}

impl ArmHandle {
    pub fn spawn() -> Self {
        let (tx, rx) = mpsc::channel(32); // bounded mailbox
        tokio::spawn(ArmActor { rx, pose: (0.0, 0.0) }.run());
        ArmHandle { tx }
    }

    pub async fn move_to(&self, x: f64, y: f64) -> Result<(), String> {
        let (reply, rx) = oneshot::channel();
        self.tx
            .send(Command::MoveTo { x, y, reply })
            .await
            .map_err(|_| "actor stopped".to_string())?;
        rx.await.map_err(|_| "actor dropped reply".to_string())?
    }

    pub async fn get_pose(&self) -> Result<(f64, f64), String> {
        let (reply, rx) = oneshot::channel();
        self.tx
            .send(Command::GetPose { reply })
            .await
            .map_err(|_| "actor stopped".to_string())?;
        rx.await.map_err(|_| "actor dropped reply".to_string())
    }
}
```

The *handle* pattern hides the channel behind a cloneable, typed API. Rust's ownership rules guarantee that `pose` is reachable only from the actor's task.

#### Typed Actors (Scala with Apache Pekko)

**Example**

```scala
import org.apache.pekko.actor.typed.{ActorRef, Behavior}
import org.apache.pekko.actor.typed.scaladsl.Behaviors

object Counter {
  sealed trait Command
  case object Increment extends Command
  final case class Get(replyTo: ActorRef[Int]) extends Command

  def apply(value: Int = 0): Behavior[Command] =
    Behaviors.receiveMessage {
      case Increment =>
        apply(value + 1)             // designate the behavior for the NEXT message
      case Get(replyTo) =>
        replyTo ! value
        Behaviors.same
    }
}
```

This shows the third actor axiom directly: state is carried in the behavior, and handling a message returns the behavior for the next one. Akka's API is nearly identical under the `akka.actor.typed` package. Akka moved to a source-available license (Business Source License) starting with version 2.7, and Apache Pekko is the Apache-licensed fork. Check current licensing before adopting either.

#### Erlang/Elixir `GenServer` and Supervisors

Erlang/OTP is the reference implementation of the actor-style runtime, with lightweight processes, per-process mailboxes, and built-in supervision.

**Example**

```elixir
defmodule Gripper do
  use GenServer

  # Client API
  def start_link(opts), do: GenServer.start_link(__MODULE__, :open, opts)
  def close(pid), do: GenServer.cast(pid, :close)          # fire-and-forget
  def state(pid), do: GenServer.call(pid, :state)          # request-reply, default 5000 ms timeout

  # Server callbacks
  @impl true
  def init(initial), do: {:ok, initial}

  @impl true
  def handle_cast(:close, _state), do: {:noreply, :closed}
  def handle_cast(:open, _state), do: {:noreply, :open}

  @impl true
  def handle_call(:state, _from, state), do: {:reply, state, state}
end

children = [%{id: Gripper, start: {Gripper, :start_link, [[name: Gripper]]}}]
{:ok, _sup} = Supervisor.start_link(children, strategy: :one_for_one)

Gripper.close(Gripper)
IO.inspect(Gripper.state(Gripper))
```

**Output**



```
:closed
```

---

### Supervision and Fault Tolerance

#### "Let It Crash"

In the OTP philosophy, actors do not try to handle every possible error defensively. An actor that reaches an unexpected state crashes, and its supervisor restarts it in a known-good initial state. This keeps business logic simple, and recovery policy lives in a separate, reviewable structure.

#### Supervision Tree

```mermaid
flowchart TD
    R[Root Supervisor] --> S1[Perception Supervisor]
    R --> S2[Motion Supervisor]
    R --> S3[Fleet Comms Supervisor]
    S1 --> C1[Camera Driver Actor]
    S1 --> C2[Detector Actor]
    S2 --> M1[Trajectory Planner Actor]
    S2 --> M2[Arm Controller Actor]
    S3 --> N1[Broker Connection Actor]
    S3 --> N2[Telemetry Uplink Actor]
```

#### Restart Strategies

| Strategy | Behavior | Use when |
| --- | --- | --- |
| One-for-one | Restart only the failed child | Children are independent |
| One-for-all | Restart every child when one fails | Children share state that becomes inconsistent on failure |
| Rest-for-one | Restart the failed child and those started after it | Later children depend on earlier ones |

A **restart intensity** limit (for example, at most $N$ restarts within $T$ seconds) prevents endless restart loops. When exceeded, the supervisor itself fails and escalates to its parent.

**Example (minimal supervisor in Python)**

```python
import asyncio
import time

async def supervise(make_actor, max_restarts: int = 3, window_s: float = 10.0):
    history: list[float] = []
    while True:
        actor = make_actor()                 # fresh instance: fresh private state
        try:
            await actor.run()                # returns normally on a clean stop
            return
        except Exception as exc:
            now = time.monotonic()
            history = [t for t in history if now - t < window_s] + [now]
            if len(history) > max_restarts:
                raise RuntimeError("restart intensity exceeded, escalating") from exc
            await asyncio.sleep(min(1.0, 0.05 * 2 ** len(history)))  # backoff before restart
```

A restarted actor normally begins with an empty mailbox and initial state. If in-flight messages or state must survive, persist them (event sourcing or snapshots) or keep the mailbox owned by the supervisor. Design commands to be safe to resend.

#### Monitoring and Failure Detection

- **Links and monitors** (Erlang) or **death watch** (Akka) notify an actor when another terminates.
- **Heartbeats and timeouts** detect unresponsive but not crashed components.
- In robotics, a **safety supervisor** should be independent of the components it watches and should command a safe state (stop motion, engage brakes) when a heartbeat is missed. Never rely on the failed actor to shut itself down.

---

### Backpressure and Queueing Mathematics

#### Why Unbounded Mailboxes Are Dangerous

If messages arrive at rate $\lambda$ and are processed at rate $\mu$, the queue is stable only when the utilization

$$\rho = \frac{\lambda}{\mu} < 1$$

If $\rho \ge 1$ for a sustained period, an unbounded queue grows without limit, consuming memory and adding latency to every message behind it.

#### Little's Law

For a stable system in steady state, the average number of items in the system equals the arrival rate times the average time each item spends in the system:

$$L = \lambda W$$

#### M/M/1 Illustration

Under the simplifying assumptions of Poisson arrivals, exponential service times, and one server (real workloads rarely match these exactly, so treat the numbers as qualitative), the mean time in system is:

$$W = \frac{1}{\mu - \lambda}$$

With $\mu = 100$ msg/s:

| Arrival rate $\lambda$ | Utilization $\rho$ | Mean time in system $W$ | Mean items in system $L$ |
| --- | --- | --- | --- |
| 50 msg/s | 0.50 | 20 ms | 1 |
| 80 msg/s | 0.80 | 50 ms | 4 |
| 95 msg/s | 0.95 | 200 ms | 19 |

Latency grows sharply as utilization approaches 1. A control pipeline that looks healthy at 80 percent load can blow its deadline at 95 percent.

#### Backpressure Strategies

| Strategy | Behavior | Suitable for |
| --- | --- | --- |
| Bounded queue, block sender | Producer waits when full | Work that must not be lost and can tolerate delay |
| Bounded queue, drop newest | Reject incoming when full | Overload shedding where recent work is least important |
| Bounded queue, drop oldest (ring buffer, `KEEP_LAST`) | Overwrite stale entries | Sensor streams where only fresh data matters |
| Conflation | Keep only the latest message per key | Pose and state updates |
| Rate limiting at the source | Producer throttles itself | Protecting downstream services |
| Credit-based flow control | Receiver grants credits to the sender | Reactive Streams and streaming pipelines |
| Load shedding with explicit error | Return "overloaded" to the caller | Request-reply services |

Choose the policy per message type. Dropping an old lidar scan is harmless, and dropping an emergency-stop command is not. Keep safety-critical messages on a separate, prioritized channel that cannot be blocked behind bulk data.

---

### Robotics Applications

#### ROS 2 as Message Passing

ROS 2 nodes communicate through three main mechanisms, all built on a middleware layer (DDS or alternatives, depending on the configured RMW implementation):

| Mechanism | Style | Typical use |
| --- | --- | --- |
| Topics | Publish/subscribe, many-to-many | Sensor streams, state broadcasts |
| Services | Request-reply | Quick queries and configuration |
| Actions | Long-running goals with feedback and cancellation | Navigation, manipulation tasks |

A node resembles an actor in that it encapsulates state and communicates through messages. The resemblance is not exact. With a `MultiThreadedExecutor` and `ReentrantCallbackGroup`, callbacks of one node can run concurrently and race on member variables. The default `MutuallyExclusiveCallbackGroup` serializes callbacks, which restores the one-message-at-a-time property within that group.

**Example (QoS chosen by message semantics)**

```python
import rclpy
from rclpy.node import Node
from rclpy.qos import QoSProfile, ReliabilityPolicy, HistoryPolicy
from sensor_msgs.msg import LaserScan

class ScanConsumer(Node):
    def __init__(self):
        super().__init__('scan_consumer')
        # Fresh data matters more than completeness: best effort, keep only the latest
        scan_qos = QoSProfile(
            reliability=ReliabilityPolicy.BEST_EFFORT,
            history=HistoryPolicy.KEEP_LAST,
            depth=1,
        )
        self.create_subscription(LaserScan, '/scan', self.on_scan, scan_qos)

    def on_scan(self, msg: LaserScan):
        self.get_logger().info(f'received scan with {len(msg.ranges)} ranges')

def main():
    rclpy.init()
    rclpy.spin(ScanConsumer())

if __name__ == '__main__':
    main()
```

Publisher and subscriber QoS must be compatible, or the connection is not established. For example, a subscriber requesting `RELIABLE` will not match a `BEST_EFFORT` publisher. Exact defaults and behavior vary by ROS 2 distribution and RMW implementation.

#### Real-Time Boundaries

A hard or firm real-time control loop must not block on locks, allocate memory, or wait on unbounded queues. A common architecture is to keep the real-time thread free of blocking operations and connect it to non-real-time actors through a **lock-free single-producer single-consumer (SPSC) ring buffer**.

**Example (SPSC queue in C++)**

```cpp
#include <array>
#include <atomic>
#include <cstddef>

template <typename T, std::size_t N>   // N must be a power of two; usable capacity is N - 1
class SpscQueue {
    static_assert((N & (N - 1)) == 0, "N must be a power of two");
public:
    bool push(const T& v) {                               // producer thread only
        auto head = head_.load(std::memory_order_relaxed);
        auto next = (head + 1) & (N - 1);
        if (next == tail_.load(std::memory_order_acquire)) return false;  // full: caller decides policy
        buf_[head] = v;
        head_.store(next, std::memory_order_release);     // publish after the write
        return true;
    }
    bool pop(T& out) {                                    // consumer thread only
        auto tail = tail_.load(std::memory_order_relaxed);
        if (tail == head_.load(std::memory_order_acquire)) return false;  // empty
        out = buf_[tail];
        tail_.store((tail + 1) & (N - 1), std::memory_order_release);
        return true;
    }
private:
    std::array<T, N> buf_{};
    alignas(64) std::atomic<std::size_t> head_{0};        // separate cache lines to limit false sharing
    alignas(64) std::atomic<std::size_t> tail_{0};
};
```

The release store on one index and the acquire load on the other establish the happens-before edge that makes the slot contents visible. The queue is correct only with exactly one producer and one consumer thread. The element type should be trivially copyable for real-time use, and a `false` return value forces an explicit overflow policy.

#### Fleet Coordination

Each robot can be modeled as an actor that owns its state and accepts commands. A fleet manager actor assigns tasks using competing-consumer or scatter-gather patterns. Resource contention (for example, a shared corridor or charging dock) is resolved by sending claims to a single **owner actor** for that resource, which serializes decisions. This removes the check-then-act races that arise when several robots inspect shared state directly.

---

### Distributed Operation

#### Location Transparency and Its Limits

Sending to an address looks the same whether the actor is local or remote, but the failure modes differ:

- Remote sends can be lost, delayed, duplicated, or reordered.
- Messages must be serialized, so use a stable schema format (Protocol Buffers, Avro, JSON with versioning) rather than language-native serialization.
- Latency differs by orders of magnitude, so an `ask` that is cheap locally may need much longer timeouts remotely.
- Partial failure is the norm. A silent peer may be crashed, slow, or partitioned, and these cannot always be told apart.

Treating remote calls as if they were local function calls is a classic source of fragility. Design every remote interaction with timeouts, retries, and idempotency.

#### Patterns for Distributed Actors

| Pattern | Purpose |
| --- | --- |
| Cluster membership and failure detection | Decide which nodes are alive, typically with gossip or heartbeat protocols |
| Sharding | Distribute many entity actors (for example, one per robot) across nodes by key |
| Virtual (managed-lifecycle) actors | The runtime activates and deactivates actors on demand, as in Microsoft Orleans and Dapr actors |
| Event sourcing and snapshots | Rebuild actor state after restart or migration |
| Outbox pattern | Write state change and outgoing message in one transaction, then publish reliably |
| Fencing tokens | Reject commands from a stale owner that lost its lease |

#### Brokers and Transports

Message brokers and protocols used in automation include MQTT (lightweight pub/sub, common for IoT and telemetry), AMQP-based brokers, Apache Kafka (durable partitioned log), NATS, and DDS (used by ROS 2). Their delivery guarantees, ordering scope, and retention differ, so consult each system's documentation and configure quality-of-service levels explicitly.

---

### Pitfalls and Mitigations

| Pitfall | Description | Mitigation |
| --- | --- | --- |
| Unbounded mailbox | Memory grows when consumers lag | Bound queues, choose a drop or block policy, monitor depth |
| Blocking inside a handler | A slow call stalls the whole mailbox and everything behind it | Use asynchronous I/O, delegate to worker actors, or use a dedicated dispatcher |
| Ask cycles | Actor A waits for B's reply while B waits for A, so neither can process the reply | Prefer `tell` with correlation IDs, add timeouts, avoid blocking waits |
| Mutable shared message contents | Sender and receiver race on the same object | Immutable messages or copies |
| Lost, duplicate, or reordered messages | Normal behavior on unreliable transports | Idempotent handlers, sequence numbers, acknowledgements |
| Poison message | A message that always crashes the handler causes an endless restart loop | Dead-letter queue, restart limits, validation at the boundary |
| Stale commands | Late delivery causes outdated actions | Deadlines or TTLs checked on receipt |
| Protocol-level races | Two correct actors interact in an unintended order | Model the protocol as a state machine, test with reordered and dropped messages |
| God actor | One actor becomes a serialization bottleneck | Shard by key, split responsibilities |
| Silent failures | Dead letters or dropped messages go unnoticed | Metrics, logging, dead-letter monitoring |

**Example (an ask cycle, and its fix)**

```python
# Problematic: each actor blocks inside receive() awaiting the other's reply.
# Neither mailbox is drained, so neither reply is ever processed.
class A(Actor):
    async def receive(self, msg):
        await self.peer_b.ask(lambda fut: Query(fut))   # waits on B

class B(Actor):
    async def receive(self, msg):
        await self.peer_a.ask(lambda fut: Query(fut))   # waits on A

# Fix: never await a peer inside receive(). Send a message carrying a correlation ID
# and handle the reply later as an ordinary message, with a timeout message to the self.
```

---

### Testing Message-Passing Systems

1. **Unit-test behavior in isolation**: feed messages to an actor and assert on outgoing messages and resulting state.
2. **Use test probes**: substitute a recording actor for collaborators and assert on the messages received.
3. **Control time**: inject a fake clock or scheduler so timeout and deadline logic is deterministic.
4. **Inject faults**: drop, duplicate, delay, and reorder messages.
5. **Property-based testing**: generate random message sequences and assert invariants such as "at most one owner per resource."
6. **Model checking**: formal tools (TLA+, SPIN) explore interleavings of abstract protocol models.
7. **Soak testing**: run long-duration tests on realistic hardware to reveal queue growth and timing issues.

**Example (fault-injecting channel for tests)**

```python
import random

class FaultyChannel:
    def __init__(self, deliver, drop: float = 0.1, dup: float = 0.1, seed: int = 0):
        self.deliver, self.drop, self.dup = deliver, drop, dup
        self.rng = random.Random(seed)       # seeded: failures are reproducible
        self.pending: list = []

    def send(self, msg) -> None:
        if self.rng.random() < self.drop:
            return                            # message lost
        copies = 2 if self.rng.random() < self.dup else 1
        self.pending.extend([msg] * copies)   # possible duplication

    def flush(self) -> None:
        self.rng.shuffle(self.pending)        # arbitrary reordering
        for m in self.pending:
            self.deliver(m)
        self.pending.clear()
```

Running a protocol's test suite through this channel verifies that handlers tolerate loss, duplication, and reordering. Seeding the generator makes any failure replayable.

---

### Choosing an Approach

| Situation | Suggested approach |
| --- | --- |
| Many independent stateful entities (robots, sessions, devices) | Actors, one per entity |
| Streaming pipeline inside one process | Channels with bounded buffers |
| Hard real-time control loop | Lock-free SPSC or fixed-size ring buffers, with no blocking and no allocation |
| One-to-many sensor distribution | Pub/sub with QoS tuned per topic |
| Long-running task with feedback and cancellation | Action-style protocol (goal, feedback, result, cancel) |
| Cross-machine coordination with failures | Actors or services plus idempotency, timeouts, supervision, and durable state where needed |
| Single small counter or flag | Plain atomic variable, since messaging would be overkill |

Message passing is not a universal replacement for shared memory. Large data (images, point clouds) often needs zero-copy or shared-memory transport with messages carrying only handles, and tight numeric kernels are usually faster with shared memory.

---

### Design Checklist

- Give each piece of mutable state exactly one owner.
- Keep messages immutable, small, versioned, and self-describing.
- Bound every queue and decide the overflow policy per message type.
- Put deadlines or TTLs on commands that cause physical motion.
- Use timeouts on every request-reply interaction and handle the timeout path.
- Make handlers idempotent wherever delivery might repeat.
- Never block inside a handler, and avoid ask cycles.
- Structure failure handling with supervisors and restart limits.
- Keep safety-critical messages on separate, prioritized paths, and run the safety monitor independently.
- Monitor queue depth, processing latency, restart counts, and dead letters.
- Test with dropped, duplicated, delayed, and reordered messages.

**Conclusion**

Message passing and the actor model reduce the burden of concurrency by giving every piece of state a single owner and making all interaction explicit. That makes systems easier to reason about, to distribute, and to recover after failure. The costs are real, though. Queues need bounds, delivery is rarely exactly-once, protocols can still race or deadlock, and latency under load grows sharply as utilization approaches one. In robotics and automation these concerns carry physical consequences. Bounded queues, deadlines on commands, independent safety supervision, and idempotent, well-tested protocols are what make actor-style architectures dependable in practice.

**Next Steps**

- Implement a small actor-based controller (for example, a gripper or docking-station owner) with a bounded mailbox, deadlines, and a supervisor.
- Measure mailbox depth and end-to-end latency under increasing load and compare with the queueing model.
- Run a protocol test suite through a fault-injecting channel and fix any handler that is not idempotent.

**Related Topics**

- Race conditions, deadlocks, and livelocks in shared-memory systems
- Memory models and lock-free data structures
- Communicating Sequential Processes (CSP) and structured concurrency
- Reactive Streams and credit-based backpressure
- Event sourcing, CQRS, and the outbox pattern
- Consensus protocols (Raft, Paxos) and distributed locks with fencing tokens
- ROS 2 executors, callback groups, and DDS quality-of-service policies
- Real-time scheduling and priority inheritance
- MQTT, Kafka, NATS, and DDS transport semantics
- Formal verification of protocols with TLA+ and SPIN
- Fault tolerance and safe-state design in robotic systems
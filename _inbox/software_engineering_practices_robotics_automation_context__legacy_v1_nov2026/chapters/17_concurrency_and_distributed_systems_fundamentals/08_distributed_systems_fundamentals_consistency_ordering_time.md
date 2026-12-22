## Distributed Systems Fundamentals


Robotic and automation platforms are distributed systems whether or not their designers intend it. A warehouse fleet coordinates dozens of robots over Wi-Fi, a manipulator cell exchanges state between a real-time controller, a vision PC, and a cloud dashboard, and a single mobile robot runs sensors, planners, and drivers on several computers linked by Ethernet or CAN. Once components communicate over a network, three questions dominate design: **what do different nodes see when they read replicated data (consistency)?**, **in what order did events happen (ordering)?**, and **what time is it, and whom can we trust about it (time)?** This reference covers the system model and its failure modes, the impossibility results that constrain designs (FLP, CAP, PACELC), consistency models from linearizability to eventual consistency, physical and logical clocks, consensus and replication, quorums, conflict resolution with CRDTs, distributed transactions, robotics-specific applications, testing with fault injection, and common pitfalls.

**Key Points**

- A distributed system has **no shared memory, no shared clock, and independent failures**. Messages can be delayed, lost, duplicated, or reordered, and a silent peer may be crashed, slow, or partitioned, with no reliable way to tell which.
- **Consistency is a spectrum.** Stronger models (linearizability) are easier to reason about but cost latency and availability. Weaker models (eventual consistency) are faster and more available but push conflict handling onto the application.
- **Physical clocks drift and disagree.** Wall-clock timestamps cannot reliably order events on different machines. Logical clocks (Lamport, vector, hybrid) capture causality without synchronized time.
- **Consensus** (Paxos, Raft) lets a group agree on a single value or log despite failures, but it requires a majority of nodes to be reachable, and it cannot guarantee progress in a fully asynchronous system with even one faulty node (FLP).
- **During a network partition, a system must choose** between consistency and availability (CAP). Decide per data type and per operation, and make the choice explicit.
- Safety-critical actions (emergency stop, collision avoidance) should never depend on cross-network consensus or remote clocks. Keep them local, and treat the network as advisory.
- Guarantees described here vary by system, configuration, and version. Verify the exact semantics of the database, broker, or middleware you use.

---

### Foundations

#### Terminology

| Term | Meaning |
| --- | --- |
| Node | A process or machine participating in the system |
| Message | A unit of communication between nodes over an unreliable network |
| Replica | A copy of data or state held by a node |
| Partition (network) | A failure that splits nodes into groups that cannot communicate with each other |
| Partition (data) | Dividing a dataset into subsets (shards) stored on different nodes |
| Safety property | "Nothing bad ever happens" (for example, two leaders are never elected in the same term) |
| Liveness property | "Something good eventually happens" (for example, every request eventually gets a response) |
| Quorum | A subset of nodes whose agreement suffices to make a decision |
| Linearizability | A strong consistency model in which operations appear to take effect instantaneously in a real-time-consistent order |
| Idempotent operation | An operation that has the same effect whether applied once or many times |

#### The Eight Fallacies

The classic "fallacies of distributed computing" list assumptions that are false and cause fragile designs: the network is reliable, latency is zero, bandwidth is infinite, the network is secure, topology does not change, there is one administrator, transport cost is zero, and the network is homogeneous. Each appears in robotics: Wi-Fi roaming drops packets, DDS discovery traffic floods a constrained link, and fleets mix firmware versions.

#### System Models

Algorithms are proven correct with respect to assumptions about timing and failures.

| Dimension | Options |
| --- | --- |
| Timing | **Synchronous** (known bounds on message delay, processing time, and clock drift), **asynchronous** (no bounds), **partially synchronous** (bounds exist but are unknown, or hold only eventually) |
| Node failure | **Crash-stop** (halts forever), **crash-recovery** (halts and may restart with or without durable state), **omission** (drops messages), **Byzantine** (arbitrary or malicious behavior) |
| Link failure | **Reliable** (eventual delivery), **fair-loss** (messages sent infinitely often are delivered infinitely often), **arbitrary** (loss, duplication, reordering, corruption) |

Most practical systems assume **partial synchrony with crash-recovery nodes**: the network usually behaves, nodes may crash and restart, and protocols must stay safe at all times while making progress only when conditions are good. Byzantine tolerance is costly (it needs at least $3f + 1$ nodes to tolerate $f$ faulty ones) and is typically reserved for adversarial settings such as blockchains and some safety-critical avionics.

#### Failure Detection

A node cannot distinguish a crashed peer from a slow one or a partitioned one. **Failure detectors** use heartbeats and timeouts to *suspect* failures, and they can be wrong. A detector is characterized by completeness (crashed nodes are eventually suspected) and accuracy (correct nodes are not suspected, at least eventually). The **phi-accrual** detector outputs a continuous suspicion level based on the observed distribution of heartbeat arrival times instead of a fixed timeout.

**Example (simple timeout-based failure detector)**

```python
import time

class HeartbeatDetector:
    def __init__(self, timeout_s: float):
        self.timeout_s = timeout_s
        self.last_seen: dict[str, float] = {}

    def heartbeat(self, node: str) -> None:
        self.last_seen[node] = time.monotonic()      # monotonic clock: immune to wall-clock jumps

    def suspected(self, node: str) -> bool:
        t = self.last_seen.get(node)
        return t is None or (time.monotonic() - t) > self.timeout_s
```

A suspicion is not proof of failure. The consequences of acting on a false suspicion (for example, two robots both believing they own a resource) must be contained by mechanisms such as leases and fencing tokens, described later.

---

### Fundamental Limits

#### Two Generals and the Impossibility of Certainty

Two parties communicating over an unreliable channel cannot reach guaranteed common knowledge that both will take an action, because the last message (or its acknowledgement) might be lost. The practical conclusion is that *exactly-once delivery is impossible in general*. Systems instead achieve **at-least-once delivery combined with idempotent or deduplicated processing**, which yields exactly-once *effect*.

#### FLP Impossibility

The Fischer, Lynch, and Paterson result (1985) shows that in a fully asynchronous system, no deterministic algorithm can guarantee consensus if even one node may crash. The intuition is that a slow node and a crashed node are indistinguishable, so an algorithm cannot safely wait or safely proceed. Practical consensus protocols sidestep FLP by using timeouts (partial synchrony) or randomization, and by preserving **safety unconditionally** while sacrificing **liveness** during bad periods.

#### CAP Theorem

For a replicated data service, when a **network partition (P)** occurs, the system must choose between **consistency (C)**, meaning linearizable reads and writes, and **availability (A)**, meaning every request to a non-failed node gets a non-error response. Partitions are a fact of networks, so the real choice is C versus A *during partitions*.

| Choice during a partition | Behavior | Typical systems (configuration-dependent) |
| --- | --- | --- |
| CP | Minority side refuses or blocks requests to preserve consistency | Consensus-backed stores such as etcd, ZooKeeper, Spanner |
| AP | All sides keep serving, and replicas diverge and later reconcile | Dynamo-style stores such as Cassandra and Riak with weak settings, CRDT-based systems |

CAP is often misused. It says nothing about normal operation, it uses a specific strong definition of consistency and availability, and many systems are tunable per request rather than fixed as "CP" or "AP".

#### PACELC

An extension: if there is a **P**artition, choose between **A** and **C**; **E**lse (normal operation), choose between **L**atency and **C**onsistency. Even without partitions, strong consistency requires coordination round trips, which add latency. This is the everyday cost of consistency, and it matters more than the rare partition.

#### Latency Floors

Coordination cannot beat the speed of light. A signal in optical fiber travels at roughly $2 \times 10^8$ m/s, so a round trip over distance $d$ has a lower bound:

$$t_{RTT} \ge \frac{2d}{c_{fiber}}$$

For $d = 5000$ km this is about 50 ms before any processing or queueing. A replication protocol requiring a cross-continent round trip per write cannot commit in less than that, which motivates regional replicas and weaker models for latency-sensitive paths.

---

### Consistency Models

A **consistency model** is a contract between a data store and its clients about which values reads may return given the history of writes.

#### The Spectrum

```mermaid
flowchart TD
    A[Strict / Linearizability] --> B[Sequential consistency]
    B --> C[Causal consistency]
    C --> D[PRAM / FIFO consistency]
    C --> E[Session guarantees: read-your-writes, monotonic reads, monotonic writes, writes-follow-reads]
    D --> F[Eventual consistency]
    E --> F
    A -. strongest, highest coordination cost .- A
    F -. weakest, lowest latency and highest availability .- F
```

Stronger models admit fewer behaviors and therefore cost more coordination. The arrows indicate that a stronger model implies the weaker ones on the path, with causal consistency and the session guarantees being related but distinct.

| Model | Guarantee | Cost |
| --- | --- | --- |
| **Linearizability** | Every operation appears to occur atomically at some point between its invocation and its response, and that order respects real time | Coordination on every operation, unavailable on the minority side of a partition |
| **Sequential consistency** | All nodes see operations in one total order that respects each client's program order, but that order need not match real time | Lower than linearizability, still requires global agreement |
| **Causal consistency** | Operations that are causally related are seen in the same order by all nodes. Concurrent operations may be seen in different orders | Can remain available during partitions |
| **Session guarantees** | Per-client promises (read-your-writes, monotonic reads, monotonic writes, writes-follow-reads) | Cheap, often sufficient for user-facing behavior |
| **Eventual consistency** | If updates stop, all replicas eventually converge to the same state. No guarantee about intermediate reads | Highest availability and lowest latency |
| **Serializability** | Transactions appear to execute in some serial order (an isolation property of transactions, not of single objects) | Concurrency control overhead |
| **Strict serializability** | Serializability plus real-time ordering, the transactional analogue of linearizability | Highest |

Linearizability and serializability are frequently confused. Linearizability concerns single-object operations and real-time order, and serializability concerns multi-object transactions and says nothing about real-time order.

#### Illustrating Anomalies

Consider a replicated robot-assignment record where robot A is assigned dock 3.

```mermaid
sequenceDiagram
    participant C1 as Client 1
    participant R1 as Replica 1
    participant R2 as Replica 2
    participant C2 as Client 2
    C1->>R1: write(dock = 3)
    R1-->>C1: ack
    Note over R1,R2: replication to R2 is delayed
    C2->>R2: read(dock)
    R2-->>C2: returns old value (none)
    Note over C2: Stale read. Legal under eventual consistency, illegal under linearizability
```

Client 2's read started after Client 1's write completed, yet it did not see the write. A linearizable store forbids this. An eventually consistent store permits it, so the application must tolerate it.

#### Session Guarantees in Practice

| Guarantee | Meaning | Failure example |
| --- | --- | --- |
| Read-your-writes | A client sees its own prior writes | An operator changes a setpoint and the dashboard still shows the old one |
| Monotonic reads | A client never sees older data after seeing newer data | A map appears to "rewind" when the client switches replicas |
| Monotonic writes | A client's writes are applied in the order issued | Configuration steps applied out of order |
| Writes-follow-reads | A write is ordered after the reads that informed it | A reply appears before the message it replies to |

A common implementation is **sticky sessions** (route a client to one replica) or passing a **version token** that the next request must satisfy (the replica waits until it has caught up to that version).

#### Checking Linearizability

Testing whether a recorded history is linearizable is NP-complete in general, but practical checkers (Knossos, Porcupine, Elle for transactional histories) explore candidate orderings efficiently for the history sizes used in tests.

**Example (a tiny history, reasoned by hand)**

| Op | Client | Invoked | Returned | Description |
| --- | --- | --- | --- | --- |
| W1 | A | t=0 | t=2 | write(x = 1) |
| R1 | B | t=3 | t=4 | read(x) returns 1 |
| R2 | C | t=5 | t=6 | read(x) returns 0 |

R2 began after W1 completed and after R1 observed the new value, yet returned the old value, so no legal linearization exists. This is a stale read.

---

### Time and Clocks

#### Physical Clocks

Each machine has a hardware oscillator whose frequency drifts with temperature, age, and voltage. Typical crystal oscillators drift on the order of tens of parts per million, which can accumulate to seconds per day unless corrected. Consequently:

- Two machines' wall clocks disagree by an unknown, time-varying offset.
- Clocks can **jump** when synchronized (forwards or backwards) or by leap-second handling, or by an administrator.
- Timestamps from different machines cannot be used to establish event order unless the uncertainty is bounded and accounted for.

| Clock type | Properties | Use for |
| --- | --- | --- |
| Time-of-day (wall clock, `CLOCK_REALTIME`) | Synchronized to UTC, may jump backwards or forwards | Logging, human-readable timestamps, certificates |
| Monotonic (`CLOCK_MONOTONIC`, `time.monotonic()`, `std::chrono::steady_clock`) | Never goes backwards, arbitrary origin, meaningful only on one machine | Timeouts, measuring durations |
| Hardware counters (TSC, PTP hardware clock) | High resolution, need calibration | Precise local timing |

**Rule:** measure durations and implement timeouts with a monotonic clock, and use wall-clock time only when a real calendar time is required.

#### Clock Synchronization

| Protocol | Typical accuracy | Notes |
| --- | --- | --- |
| NTP | Milliseconds over the internet, sub-millisecond on a good LAN | Widely available, accuracy depends on network asymmetry |
| PTP (IEEE 1588) | Sub-microsecond with hardware timestamping and supporting switches | Used in industrial automation, telecom, and high-frequency trading |
| GPS/GNSS disciplined clocks | Tens to hundreds of nanoseconds at the receiver | Needs antenna visibility. Unsuitable indoors without a distributed reference |
| chrony | Better behavior than classic ntpd in intermittent or virtualized setups | Common on modern Linux |

**Cristian's algorithm and NTP offset estimation.** A client records the local send time $t_0$, the server reports its time $T_s$, and the client records the receive time $t_3$. Assuming symmetric network delay, the round trip is $\delta = t_3 - t_0$, and the estimated offset of the server relative to the client is:

$$\theta \approx T_s + \frac{\delta}{2} - t_3$$

The error is bounded by half the round trip, so the estimate has uncertainty of up to $\pm \delta / 2$. Asymmetric paths (common on Wi-Fi and cellular) violate the symmetry assumption and add unbounded error.

**Example (worked calculation)**

The client sends at $t_0 = 100.000$ s, the server replies with $T_s = 100.060$ s, and the client receives at $t_3 = 100.040$ s. Then $\delta = 0.040$ s, and $\theta \approx 100.060 + 0.020 - 100.040 = 0.040$ s. The client's clock is estimated to be 40 ms behind, with uncertainty up to $\pm 20$ ms.

#### Bounded-Uncertainty Clocks

Google's Spanner uses the **TrueTime** API, which exposes time as an interval $[\text{earliest}, \text{latest}]$ derived from GPS and atomic clocks. A transaction commits and then *waits out* the uncertainty interval ("commit wait") so that timestamp order matches real-time order, yielding external consistency. The idea is general: a clock that reports its own error bound lets a system reason safely about ordering, and a clock that does not is a hazard.

#### Time in Robotics Stacks

- **Timestamp sensor data at acquisition**, not on arrival. A lidar message stamped when it reaches the planner has absorbed unknown transport and queueing latency.
- **Hardware triggering or PTP-synchronized timestamps** are needed for multi-camera rigs and sensor fusion, because a 10 ms error at 2 m/s is 2 cm of position error, and on a fast arm or rotating lidar it is worse.
- ROS 2 messages carry a `header.stamp`, and `tf2` uses timestamps to interpolate coordinate transforms. Mismatched clocks between machines cause "extrapolation into the future" errors and misregistered sensor data.
- **Simulated time** (`use_sim_time`, a published `/clock` topic) makes tests reproducible and lets a simulator run faster or slower than real time. Every node must consistently use the same time source.
- Never use a remote machine's wall clock to decide whether a local safety action is stale. Use a local monotonic deadline.

---

### Ordering of Events

#### Happens-Before

Lamport's happens-before relation $\rightarrow$ defines a partial order on events in a distributed execution:

1. If $a$ and $b$ are events on the same process and $a$ occurs before $b$, then $a \rightarrow b$.
2. If $a$ is the sending of a message and $b$ is its receipt, then $a \rightarrow b$.
3. If $a \rightarrow b$ and $b \rightarrow c$, then $a \rightarrow c$.

Events not related by $\rightarrow$ are **concurrent**, written $a \parallel b$. There is no meaningful "which came first" for concurrent events, because no information could have flowed between them.

#### Lamport Clocks

Each process keeps an integer counter $L$:

- Before each local event or send: $L \leftarrow L + 1$, and attach $L$ to outgoing messages.
- On receiving a message with timestamp $L_m$: $L \leftarrow \max(L, L_m) + 1$.

The **clock condition** holds: $a \rightarrow b \Rightarrow L(a) < L(b)$. The converse does **not** hold, so $L(a) < L(b)$ does not imply $a \rightarrow b$. Lamport timestamps give a consistent total order (break ties with process ID) but cannot detect concurrency.

**Example**

```python
class LamportClock:
    def __init__(self):
        self.time = 0

    def tick(self) -> int:                 # local event
        self.time += 1
        return self.time

    def send(self) -> int:                 # timestamp attached to an outgoing message
        return self.tick()

    def receive(self, msg_time: int) -> int:
        self.time = max(self.time, msg_time) + 1
        return self.time

a, b = LamportClock(), LamportClock()
t_send = a.send()          # A sends: L=1
b.tick()                   # B does unrelated local work: L=1
t_recv = b.receive(t_send) # B receives: L = max(1, 1) + 1 = 2
print(t_send, t_recv)
```

**Output**



```
1 2
```

#### Vector Clocks

A vector clock for $n$ processes holds one counter per process, $V[1..n]$:

- Local event or send at process $i$: $V[i] \leftarrow V[i] + 1$ (and attach $V$ to sends).
- On receive with vector $V_m$: $V[j] \leftarrow \max(V[j], V_m[j])$ for all $j$, then $V[i] \leftarrow V[i] + 1$.

Comparison rules:

$$V(a) < V(b) \iff \forall j: V(a)[j] \le V(b)[j] \ \wedge\ \exists j: V(a)[j] < V(b)[j]$$



$$a \rightarrow b \iff V(a) < V(b), \qquad a \parallel b \iff V(a) \not< V(b) \ \wedge\ V(b) \not< V(a)$$

Vector clocks **characterize** causality exactly (both directions), at the cost of $O(n)$ space per timestamp. Dynamo-style stores use them (or the compact dotted version vectors) to detect conflicting concurrent writes.

**Example**

```python
class VectorClock:
    def __init__(self, node_id: str, nodes: list[str]):
        self.id = node_id
        self.v = {n: 0 for n in nodes}

    def tick(self) -> dict:
        self.v[self.id] += 1
        return dict(self.v)

    def receive(self, other: dict) -> dict:
        for n, c in other.items():
            self.v[n] = max(self.v[n], c)
        self.v[self.id] += 1
        return dict(self.v)

def compare(a: dict, b: dict) -> str:
    le = all(a[n] <= b[n] for n in a)
    ge = all(a[n] >= b[n] for n in a)
    if a == b:        return "equal"
    if le:            return "a happened-before b"
    if ge:            return "b happened-before a"
    return "concurrent"

nodes = ["A", "B"]
a, b = VectorClock("A", nodes), VectorClock("B", nodes)
e1 = a.tick()            # A: {A:1, B:0}
e2 = b.tick()            # B: {A:0, B:1}  (independent of e1)
print(compare(e1, e2))
e3 = b.receive(e1)       # B after receiving A's message: {A:1, B:2}
print(compare(e1, e3))
```

**Output**



```
concurrent
a happened-before b
```

```mermaid
sequenceDiagram
    participant A as Process A
    participant B as Process B
    participant C as Process C
    Note over A: e1 V=[1,0,0]
    A->>B: message m1 with V=[1,0,0]
    Note over B: e2 receive V=[1,1,0]
    Note over C: e3 local V=[0,0,1]
    B->>C: message m2 with V=[1,1,0]
    Note over C: e4 receive V=[1,1,2]
    Note over A,C: e1 happened-before e4. e3 is concurrent with e1 and e2.
```

#### Hybrid Logical Clocks

A **hybrid logical clock (HLC)** combines a physical time component with a logical counter. It stays close to wall-clock time (useful for humans and for time-based queries) while preserving the Lamport clock condition even when physical clocks are skewed. The timestamp is a pair $(l, c)$, where $l$ tracks the maximum physical time seen and $c$ breaks ties. HLCs are used in CockroachDB and related systems, and their size is $O(1)$ in contrast to vector clocks.

**Example (simplified HLC)**

```python
import time

class HLC:
    def __init__(self):
        self.l = 0          # logical component of physical time (ms)
        self.c = 0          # counter for events within the same l

    def _pt(self) -> int:
        return int(time.time() * 1000)

    def now(self) -> tuple[int, int]:         # local or send event
        pt = self._pt()
        if pt > self.l:
            self.l, self.c = pt, 0
        else:
            self.c += 1
        return (self.l, self.c)

    def update(self, l_m: int, c_m: int) -> tuple[int, int]:   # receive event
        pt = self._pt()
        l_new = max(self.l, l_m, pt)
        if l_new == self.l == l_m:
            self.c = max(self.c, c_m) + 1
        elif l_new == self.l:
            self.c += 1
        elif l_new == l_m:
            self.c = c_m + 1
        else:
            self.c = 0
        self.l = l_new
        return (self.l, self.c)
```

Timestamps compare lexicographically as $(l, c)$ pairs. The design bounds how far $l$ can run ahead of true physical time as long as clock skew stays bounded.

#### Total Order Broadcast

Some applications need every node to process the same messages in the same order (replicated state machines). **Total order (atomic) broadcast** delivers messages to all nodes in one agreed order. It is equivalent in difficulty to consensus, and logs maintained by Raft, Paxos, or Kafka partitions realize it.

#### Sequence Numbers and Fencing

When exact ordering across senders is not needed, a per-sender monotonically increasing **sequence number** lets a receiver detect loss, duplication, and reordering from that sender, and discard stale messages.

**Example (receiver-side ordering and deduplication)**

```python
class OrderedReceiver:
    def __init__(self):
        self.next_seq = 0
        self.buffer: dict[int, object] = {}

    def on_message(self, seq: int, payload) -> list:
        """Returns the payloads now deliverable in order. Duplicates and old messages are dropped."""
        if seq < self.next_seq or seq in self.buffer:
            return []                                 # duplicate or already delivered
        self.buffer[seq] = payload
        out = []
        while self.next_seq in self.buffer:
            out.append(self.buffer.pop(self.next_seq))
            self.next_seq += 1
        return out
```

The buffer is unbounded here. A production receiver bounds it and requests retransmission of missing sequence numbers, or declares a gap and resynchronizes.

---

### Consensus and Replication

#### The Consensus Problem

A set of nodes must agree on a value such that:

- **Agreement**: no two correct nodes decide different values.
- **Validity**: the decided value was proposed by some node.
- **Termination**: every correct node eventually decides (liveness, which FLP says cannot be guaranteed in a fully asynchronous system).

Consensus underpins leader election, atomic commit, distributed locks, configuration management, and replicated logs.

#### Quorums

With $N$ replicas, a write quorum of size $W$ and a read quorum of size $R$ are guaranteed to overlap in at least one replica when:

$$R + W > N$$

This overlap means a read contacts at least one replica that saw the latest acknowledged write. For majority quorums, $W = R = \lfloor N/2 \rfloor + 1$, and the system tolerates $f$ crash failures with $N \ge 2f + 1$.

| $N$ | Majority | Crash failures tolerated |
| --- | --- | --- |
| 3 | 2 | 1 |
| 5 | 3 | 2 |
| 7 | 4 | 3 |

Even cluster sizes add cost without adding fault tolerance (4 nodes tolerate 1 failure, the same as 3), which is why odd sizes are standard. Quorum overlap alone does **not** guarantee linearizability in Dynamo-style systems, because sloppy quorums, concurrent writes, and clock-based conflict resolution can still produce anomalies. Consult the store's documentation.

**Example (tunable consistency arithmetic)**

With $N = 3$, choosing $W = 2$, $R = 2$ gives $R + W = 4 > 3$ (overlap, stronger reads). Choosing $W = 1$, $R = 1$ gives $R + W = 2 \le 3$ (fast, may read stale data).

#### Raft Overview

Raft is a consensus algorithm designed for understandability. It keeps a replicated log and decomposes the problem into leader election, log replication, and safety.

| Concept | Description |
| --- | --- |
| Roles | Each node is a follower, candidate, or leader |
| Term | A monotonically increasing epoch number. At most one leader per term |
| Leader election | A follower that hears no heartbeat within a randomized election timeout becomes a candidate, increments its term, and requests votes. A majority of votes wins |
| Log replication | The leader appends client commands to its log and replicates them. An entry is **committed** once stored on a majority, then applied to the state machine |
| Safety | A candidate's log must be at least as up to date as a voter's log to receive its vote, which ensures committed entries are never lost |

```mermaid
stateDiagram-v2
    [*] --> Follower
    Follower --> Candidate: election timeout, no heartbeat
    Candidate --> Leader: receives majority of votes
    Candidate --> Follower: discovers current leader or higher term
    Candidate --> Candidate: split vote, timeout, new term
    Leader --> Follower: discovers higher term
```

Randomized election timeouts break symmetry so that simultaneous candidacies (a livelock risk) resolve quickly.

```mermaid
sequenceDiagram
    participant Cl as Client
    participant L as Leader
    participant F1 as Follower 1
    participant F2 as Follower 2
    Cl->>L: command
    L->>L: append to local log
    L->>F1: AppendEntries(entry)
    L->>F2: AppendEntries(entry)
    F1-->>L: success
    Note over L: Majority (leader + F1) has the entry: committed
    L->>L: apply to state machine
    L-->>Cl: result
    L->>F2: AppendEntries (later, including commit index)
```

**Read handling.** A leader that has been partitioned away may not know it was deposed. To serve a **linearizable read**, the leader must confirm it is still leader (a heartbeat round to a majority, often called ReadIndex) or rely on a leader lease that depends on bounded clock drift. Serving reads from a follower may return stale data.

**Practical points.** Production systems such as etcd and Consul use Raft. Consensus throughput is bounded by the leader and by disk sync latency, so a consensus cluster suits small, critical metadata (configuration, leader election, locks, task assignment records) and not bulk sensor data. The exact tuning of timeouts and durability settings varies by implementation.

#### Paxos Overview

Paxos (Lamport) solves single-value consensus with proposers, acceptors, and learners in two phases: **prepare/promise**, in which a proposer obtains promises from a majority not to accept lower-numbered proposals, and **accept/accepted**, in which it asks the majority to accept a value. **Multi-Paxos** chains instances into a log and stabilizes a leader to skip the prepare phase. Raft and Multi-Paxos are comparable in guarantees, and Raft is generally considered easier to implement correctly.

#### Replication Strategies

| Strategy | Mechanism | Consistency | Trade-off |
| --- | --- | --- | --- |
| Single-leader (primary-backup) | Writes go to one leader, which replicates to followers | Strong if reads go to the leader and replication is synchronous | Leader is a bottleneck and a failover risk. Asynchronous replication can lose acknowledged writes on failover |
| Multi-leader | Several nodes accept writes and replicate to each other | Weak, needs conflict resolution | Good for geo-distribution and offline operation |
| Leaderless (Dynamo-style) | Clients write to and read from quorums | Tunable, eventually consistent by default | Needs read repair, anti-entropy, and conflict handling |
| State-machine replication | Deterministic state machines apply the same ordered log | Strong with consensus | Requires deterministic operations |
| Chain replication | Writes flow down a chain, reads are served from the tail | Strong | Latency grows with chain length |

**Split brain.** If two nodes both believe they are leader (for example, after a partition heals), conflicting writes occur. Prevent it with quorum-based leader election (Raft terms), **leases**, and **fencing tokens**.

#### Leases and Fencing Tokens

A **lease** is a time-limited grant of ownership (of a lock, a leadership role, or a resource). A holder must stop using the resource when the lease expires. Leases depend on clocks, but only on bounded *drift* measured locally with a monotonic clock, not on synchronized wall clocks. A process can still pause (garbage collection, scheduling, a blocked I/O call) past its lease expiry and then resume, believing it still holds the lease.

A **fencing token** fixes this: the lock service issues a monotonically increasing token with each grant, and the protected resource rejects any request carrying a token lower than the highest it has seen.

```mermaid
sequenceDiagram
    participant C1 as Robot 1
    participant LS as Lock service
    participant C2 as Robot 2
    participant R as Dock controller
    C1->>LS: acquire lock
    LS-->>C1: granted, token 33
    Note over C1: Robot 1 stalls. Lease expires
    C2->>LS: acquire lock
    LS-->>C2: granted, token 34
    C2->>R: dock command with token 34
    R-->>C2: accepted, highest token = 34
    Note over C1: Robot 1 resumes, still believes it holds the lock
    C1->>R: dock command with token 33
    R-->>C1: rejected, stale token
```

**Example (resource that enforces fencing)**

```python
class FencedResource:
    def __init__(self):
        self.highest_token = -1
        self.owner = None

    def command(self, token: int, who: str, action: str) -> bool:
        if token < self.highest_token:
            return False                      # stale holder: reject
        self.highest_token = token
        self.owner = who
        # ... perform action ...
        return True
```

The resource itself must check the token. A lock service alone cannot prevent a stale holder from acting, because the stale holder does not know it is stale.

---

### Conflict Resolution and CRDTs

When replicas accept concurrent writes (multi-leader or leaderless designs, or offline-capable robots), they diverge and must **merge**.

#### Strategies

| Strategy | Behavior | Risk |
| --- | --- | --- |
| Last-writer-wins (LWW) | Keep the write with the highest timestamp | Silently discards concurrent writes. Clock skew can make an older write "win" |
| Application-level merge | Store all concurrent versions (siblings) and let the application reconcile | Application complexity |
| Operational transformation | Transform concurrent operations so they commute | Complex to get right (collaborative editing) |
| CRDTs | Data types whose merge is mathematically guaranteed to converge | Limited to types with a suitable merge, metadata growth |

#### CRDTs

A **conflict-free replicated data type** defines a merge that is **commutative, associative, and idempotent**, so replicas that have received the same set of updates converge to the same state regardless of order, duplication, or delay. This gives **strong eventual consistency**: replicas that have received the same updates are in the same state, without coordination.

State-based CRDTs (CvRDTs) merge by taking the **join** (least upper bound) in a semilattice:

$$\text{merge}(a, b) = a \sqcup b, \quad a \sqcup b = b \sqcup a, \quad (a \sqcup b) \sqcup c = a \sqcup (b \sqcup c), \quad a \sqcup a = a$$

**Example (G-Counter and PN-Counter)**

A grow-only counter keeps one slot per replica. Each replica increments only its own slot, merge takes the element-wise maximum, and the value is the sum.

```python
class GCounter:
    def __init__(self, node_id: str):
        self.id = node_id
        self.counts: dict[str, int] = {}

    def increment(self, n: int = 1) -> None:
        self.counts[self.id] = self.counts.get(self.id, 0) + n

    def value(self) -> int:
        return sum(self.counts.values())

    def merge(self, other: "GCounter") -> None:
        for node, c in other.counts.items():
            self.counts[node] = max(self.counts.get(node, 0), c)

class PNCounter:
    """Supports decrements by pairing two G-Counters."""
    def __init__(self, node_id: str):
        self.p, self.n = GCounter(node_id), GCounter(node_id)
    def increment(self, k: int = 1): self.p.increment(k)
    def decrement(self, k: int = 1): self.n.increment(k)
    def value(self) -> int: return self.p.value() - self.n.value()
    def merge(self, other: "PNCounter") -> None:
        self.p.merge(other.p); self.n.merge(other.n)

a, b = GCounter("robot_a"), GCounter("robot_b")
a.increment(3)                # robot A counts 3 picked items offline
b.increment(2)                # robot B counts 2 picked items offline
a.merge(b); b.merge(a)        # replicas exchange state in any order, any number of times
print(a.value(), b.value())
```

**Output**



```
5 5
```

**Example (LWW-Register and OR-Set)**

```python
class LWWRegister:
    def __init__(self):
        self.value, self.ts, self.node = None, (0, ""), ""

    def set(self, value, ts: int, node: str):
        if (ts, node) > (self.ts[0], self.node):          # node id breaks timestamp ties
            self.value, self.ts, self.node = value, (ts, node), node
            self.ts = (ts, node)

    def merge(self, other: "LWWRegister"):
        if (other.ts[0], other.node) > (self.ts[0], self.node):
            self.value, self.ts, self.node = other.value, other.ts, other.node

# OR-Set (observed-remove set): add-wins semantics using unique tags
import uuid
class ORSet:
    def __init__(self):
        self.adds: dict = {}        # element -> set of tags
        self.removes: set = set()   # tombstoned tags

    def add(self, e):
        self.adds.setdefault(e, set()).add(uuid.uuid4().hex)

    def remove(self, e):
        self.removes |= self.adds.get(e, set())          # remove only the tags observed so far

    def contains(self, e) -> bool:
        return bool(self.adds.get(e, set()) - self.removes)

    def merge(self, other: "ORSet"):
        for e, tags in other.adds.items():
            self.adds.setdefault(e, set()).update(tags)
        self.removes |= other.removes
```

In an OR-Set, a concurrent add and remove of the same element resolve in favor of the add, because the remove only covers tags it had observed. LWW-registers are easy but lossy, and they rely on timestamps that can be skewed.

**Limits of CRDTs.** They cannot enforce invariants that need coordination (for example, "the balance never goes below zero" or "at most one robot owns this dock"). Those require consensus, reservations, or a single owner.

**Robotics use.** CRDTs suit fleet-wide counters, shared semantic maps merged from many robots, annotations, and configuration that must survive partitions and offline periods. They do not suit exclusive resource claims.

---

### Distributed Transactions and Sagas

#### Two-Phase Commit (2PC)

A coordinator asks all participants to **prepare** (vote yes or no, durably recording a yes), then, if all vote yes, tells them to **commit**, otherwise to **abort**.

```mermaid
sequenceDiagram
    participant Co as Coordinator
    participant P1 as Participant 1
    participant P2 as Participant 2
    Co->>P1: prepare
    Co->>P2: prepare
    P1-->>Co: vote yes
    P2-->>Co: vote yes
    Note over Co: Decision logged durably: commit
    Co->>P1: commit
    Co->>P2: commit
    P1-->>Co: ack
    P2-->>Co: ack
```

2PC is **blocking**: if the coordinator crashes after participants voted yes and before they learn the decision, participants hold locks and cannot decide on their own. Three-phase commit reduces blocking under strong timing assumptions that are not valid on real networks. Modern systems commonly run 2PC on top of a consensus-replicated coordinator (as in Spanner) to avoid a single point of failure.

#### Sagas

A **saga** breaks a long-running business operation into a sequence of local transactions, each with a **compensating action** that semantically undoes it. If step $k$ fails, the saga runs the compensations for steps $k-1, \dots, 1$. Sagas give up isolation (intermediate states are visible) in exchange for availability and avoiding distributed locks.

**Example (robot task saga with compensation)**

```python
class Saga:
    def __init__(self):
        self.steps = []          # list of (do, undo)

    def add(self, do, undo):
        self.steps.append((do, undo))
        return self

    def run(self) -> bool:
        done = []
        for do, undo in self.steps:
            try:
                do()
                done.append(undo)
            except Exception:
                for u in reversed(done):          # compensate in reverse order
                    try:
                        u()
                    except Exception:
                        pass                      # real systems retry and alert: compensations must be idempotent
                return False
        return True

saga = (Saga()
        .add(lambda: reserve_robot("r7"),   lambda: release_robot("r7"))
        .add(lambda: reserve_dock("d3"),    lambda: release_dock("d3"))
        .add(lambda: dispatch_pick("o42"),  lambda: cancel_pick("o42")))
```

Both the steps and their compensations must be **idempotent**, because they will be retried. Compensations cannot undo physical effects (a pallet already moved), so model those as forward-corrective actions.

#### Idempotency and the Outbox Pattern

To deliver a message and update a database reliably, write the state change and the outgoing message to an **outbox table** in one local transaction, then have a relay publish outbox rows with at-least-once delivery. Consumers deduplicate using a message ID.

```sql
BEGIN;
UPDATE tasks SET status = 'assigned', owner = :robot WHERE id = :task AND status = 'pending';
INSERT INTO outbox (id, topic, payload) VALUES (:msg_id, 'task.assigned', :payload);
COMMIT;
-- A separate relay reads unsent outbox rows, publishes them, and marks them sent.
```

---

### Robotics Applications

| Problem | Appropriate tool | Notes |
| --- | --- | --- |
| Exclusive resource (dock, corridor, charger) | Single owner actor, or consensus-backed lock with lease and fencing | Claims go to one arbiter. Robots treat a lost lease as "stop" |
| Fleet task assignment | Single-leader scheduler with optimistic versioning, replicated by Raft for availability | Use version checks (`WHERE version = :seen`) to make claims atomic |
| Shared map or semantic layer merged from many robots | CRDT or merge-by-design data structure | Tolerates offline periods and partitions |
| Sensor fusion across machines | Synchronized clocks (PTP or hardware trigger) and timestamps at acquisition | Quantify and monitor clock offset |
| Telemetry and logging | At-most-once or at-least-once, eventually consistent | Loss tolerance and batching |
| Configuration rollout | Consensus store (etcd, Consul) with versioned configs | Robots cache the last known good config |
| Command and control of actuators | Local authority with deadlines, never waiting on remote consensus | Commands carry a TTL and a sequence number |
| Emergency stop | Hard-wired or local safety controller, independent of the network | Network loss must default to safe |

#### Design Principles for Robot Fleets

1. **Local autonomy first.** A robot must remain safe and, ideally, useful when disconnected. Treat the network as unreliable and high latency by default, and design degraded modes.
2. **Separate safety from coordination.** Collision avoidance and stopping logic run locally with local sensing. Coordination improves efficiency and never determines safety.
3. **Bounded staleness.** Attach a timestamp or version to shared state and define how old is too old. A robot that has not heard from the fleet manager within a deadline falls back to a safe behavior.
4. **Single writer where possible.** Partition ownership (each robot owns its own state record, each zone has one arbiter) to avoid write conflicts entirely.
5. **Idempotent commands with deadlines.** Commands include an ID (deduplication), a sequence number or epoch (ordering, fencing), and an expiry (staleness).
6. **Explicit failure semantics.** For every remote interaction, define the behavior on timeout, duplicate reply, and late reply.

**Example (command envelope with epoch, sequence, and deadline)**

```python
from dataclasses import dataclass
import time

@dataclass(frozen=True)
class Command:
    cmd_id: str
    epoch: int             # leader/lease generation: fencing token
    seq: int               # per-sender sequence number
    expires_monotonic_ns: int    # deadline in the RECEIVER's monotonic clock domain (see note)
    action: str

class RobotCommandGate:
    def __init__(self):
        self.highest_epoch = -1
        self.last_seq: dict[int, int] = {}
        self.seen_ids: set[str] = set()

    def accept(self, c: Command) -> bool:
        if c.epoch < self.highest_epoch:
            return False                           # stale leader
        self.highest_epoch = max(self.highest_epoch, c.epoch)
        if c.cmd_id in self.seen_ids:
            return False                           # duplicate
        if c.seq <= self.last_seq.get(c.epoch, -1):
            return False                           # reordered or replayed
        if time.monotonic_ns() > c.expires_monotonic_ns:
            return False                           # too old to execute safely
        self.seen_ids.add(c.cmd_id)
        self.last_seq[c.epoch] = c.seq
        return True
```

Monotonic clocks are local to each machine, so a sender cannot compute an expiry in the receiver's monotonic domain. Practical designs transmit a **relative time-to-live** and let the receiver convert it on arrival (`expires = now_monotonic + ttl`, minus a conservative estimate of transit delay), or use synchronized clocks (PTP) with a known error bound. Also, the `seen_ids` set grows without bound, so a real implementation evicts old entries based on the deadline window.

#### ROS 2 and DDS Notes

- DDS provides QoS policies (reliability, durability, history, deadline, lifespan, liveliness) that map directly to these concerns. **Deadline** detects missing periodic data, **lifespan** drops stale samples, and **liveliness** implements failure detection. Defaults and supported behavior vary by RMW implementation and distribution.
- DDS and ROS 2 do not provide consensus or linearizable shared state. Topics are best-effort or reliable pub/sub streams, so anything requiring agreement (leader election, resource locks) needs an additional mechanism.
- Multi-robot setups often separate discovery domains or use bridges and cloud brokers. Verify that timestamps, namespaces, and QoS survive the bridge.

---

### Testing Distributed Systems

1. **Fault injection.** Introduce packet loss, delay, duplication, reordering, partitions, process crashes, and disk stalls. Tools include `tc netem` and Toxiproxy for network faults, Chaos Mesh and similar for containers, and process kills.
2. **Jepsen-style testing.** Generate concurrent client operations against a cluster while injecting faults, record the history of invocations and responses, and check the history against a consistency model with a checker (Knossos, Elle, Porcupine). This has found consistency bugs in many production databases.
3. **Deterministic simulation.** Run the whole system in a single-threaded simulator with simulated time, network, and disk, driven by a seeded random generator, so any failure is exactly reproducible (the approach used by FoundationDB and TigerBeetle).
4. **Model checking.** TLA+ (with the TLC or Apalache checkers) and P explore all interleavings of an abstract protocol model and verify safety and liveness properties, which is valuable for arbitration, election, and recovery protocols before any code is written.
5. **Property-based tests** of merge functions: check that merge is commutative, associative, and idempotent over random inputs.
6. **Clock-fault tests.** Step clocks forward and backward, freeze them, and skew them between nodes, and confirm that timeouts, leases, and ordering logic still behave safely.
7. **Soak tests on real hardware and real networks**, including Wi-Fi roaming and congestion, because simulated networks seldom reproduce real failure correlations.

**Example (property test that a CRDT merge converges)**

```python
import random

def test_gcounter_convergence():
    for seed in range(200):
        rng = random.Random(seed)
        replicas = [GCounter(f"n{i}") for i in range(4)]
        for _ in range(50):
            rng.choice(replicas).increment(rng.randint(1, 3))     # concurrent local updates
        # Merge in random pairwise order, with duplicates, until everyone has seen everyone
        for _ in range(100):
            a, b = rng.sample(replicas, 2)
            a.merge(b)
        for r in replicas:                                        # final full gossip round
            for s in replicas:
                r.merge(s)
        values = {r.value() for r in replicas}
        assert len(values) == 1, f"seed {seed}: replicas diverged {values}"
```

**Example (deterministic fault-injecting network for a simulator)**

```python
import random

class SimNetwork:
    def __init__(self, seed: int, drop=0.1, dup=0.05, max_delay=5):
        self.rng = random.Random(seed)
        self.drop, self.dup, self.max_delay = drop, dup, max_delay
        self.queue: list[tuple[int, str, object]] = []       # (deliver_at_tick, dest, message)
        self.now = 0
        self.partitioned: set[frozenset] = set()

    def send(self, src: str, dst: str, msg) -> None:
        if frozenset((src, dst)) in self.partitioned or self.rng.random() < self.drop:
            return                                           # lost
        copies = 2 if self.rng.random() < self.dup else 1
        for _ in range(copies):
            self.queue.append((self.now + self.rng.randint(0, self.max_delay), dst, msg))

    def step(self) -> list:
        self.now += 1
        ready = [m for m in self.queue if m[0] <= self.now]
        self.queue = [m for m in self.queue if m[0] > self.now]
        self.rng.shuffle(ready)                              # arbitrary order among due messages
        return [(dst, msg) for _, dst, msg in ready]
```

Because the generator is seeded, any failing scenario can be replayed exactly, which turns an intermittent distributed bug into a reproducible test case.

---

### Pitfalls and Mitigations

| Pitfall | Description | Mitigation |
| --- | --- | --- |
| Trusting wall-clock timestamps for ordering | Skew and jumps reorder events, LWW discards the wrong write | Logical or hybrid clocks, version vectors, bounded-uncertainty time |
| Timeouts with wall clocks | A clock step causes spurious or missed timeouts | Monotonic clocks for all durations |
| Treating suspicion as fact | A slow node declared dead keeps acting | Leases, fencing tokens, epoch numbers |
| Split brain | Two leaders or two owners after a partition | Quorum election, leases with fencing, single arbiter |
| Assuming exactly-once delivery | Retries duplicate effects | Idempotent handlers, deduplication IDs, outbox pattern |
| Stale reads mistaken for bugs, or unnoticed | Replica lag returns old data | Choose the model deliberately, read-your-writes via tokens, read from the leader where needed |
| Unbounded retries | Retry storms overload a recovering service | Exponential backoff with jitter, circuit breakers, retry budgets |
| Synchronous remote calls in control paths | Network latency and failure stall the loop | Asynchronous calls, local fallback, deadlines |
| Even-sized consensus clusters | No extra fault tolerance, added cost | Odd cluster sizes (3 or 5) |
| Consensus on the hot path | Leader and disk sync limit throughput | Keep consensus for metadata, partition data by key |
| Ignoring clock uncertainty | Decisions assume exact time | Track error bounds, wait out uncertainty, or avoid time-based decisions |
| Clock jumps after reconnect | A robot returning from offline has a stale clock | Resynchronize before acting, reject data with implausible timestamps |
| Unbounded metadata growth | Vector clocks, tombstones, dedup sets grow forever | Garbage collection with causal stability, windows, compaction |
| Testing only the happy path | Partition and crash bugs surface only in production | Fault injection, Jepsen-style and simulation testing |
| Mixing consistency assumptions | One component assumes linearizable, the store provides less | Document the guarantee each interface relies on, and test it |

---

### Choosing an Approach

| Requirement | Suggested approach |
| --- | --- |
| Exactly one owner of a resource, even across failures | Consensus-backed lock with lease and fencing token, or a single arbiter actor |
| Replicated configuration with strong guarantees | Raft or Paxos-based store (etcd, Consul, ZooKeeper) |
| High availability with offline operation and automatic merge | CRDTs or multi-leader replication with defined merge |
| Order-sensitive event stream | Partitioned log with per-key ordering (Kafka-style), or total order broadcast if global order is needed |
| Detect concurrent conflicting updates | Version vectors or dotted version vectors |
| Human-readable timestamps with causality preserved | Hybrid logical clocks |
| Sub-microsecond timestamp agreement across machines | PTP with hardware timestamping, or hardware triggers |
| Multi-step business workflow across services | Saga with idempotent steps and compensations |
| Atomic update across a few databases that all support it | 2PC (accepting blocking risk), or redesign to avoid cross-database transactions |
| Telemetry, logs, metrics | Asynchronous, at-least-once, eventual consistency |
| Safety-critical actuation | Local authority, hard-wired safety, network advisory only |

---

### Design Checklist

- State, for every piece of shared data, the consistency model required and what happens during a partition (CP or AP behavior).
- Assign each mutable record a single owner or a defined merge function.
- Use monotonic clocks for timeouts and durations, and never use remote wall-clock time for safety decisions.
- Timestamp sensor data at acquisition, monitor clock offset, and reject data outside an error bound.
- Use logical or hybrid clocks, or version vectors, when event order matters across nodes.
- Make every message and operation idempotent, and include IDs, sequence numbers, epochs, and deadlines.
- Protect exclusive resources with leases and fencing tokens that the resource itself enforces.
- Use consensus only for small, critical, low-rate state, with odd cluster sizes.
- Add backoff with jitter and bounded retries to every retry loop.
- Define timeout, duplicate, and late-reply behavior for every remote interaction.
- Give each robot a safe degraded mode when the network or coordinator is unavailable.
- Test with injected faults (loss, delay, partition, crash, clock skew) and check histories against the claimed model.
- Verify the exact guarantees of each database, broker, and middleware against its documentation for the version in use.

**Conclusion**

Distributed systems cannot rely on shared memory, a shared clock, or reliable communication, so every coordination decision is a trade among consistency, availability, and latency. The impossibility results (two generals, FLP, CAP) explain why no design gets all three, and the practical toolkit follows from them: logical and hybrid clocks for ordering without trusting wall time, quorums and consensus for agreement on critical state, leases and fencing tokens to contain wrongly suspected failures, idempotent messaging for exactly-once effects, and CRDTs or single-owner designs to avoid coordination altogether. In robotics and automation, the stakes are physical. Keeping safety and real-time control local, treating the network and remote clocks as advisory, bounding staleness with deadlines, and proving designs under injected faults are what allow a fleet to remain dependable when the network, the clocks, or individual nodes inevitably misbehave.

**Next Steps**

- Write down, for each shared data item in an existing system, the required consistency model, the owner, and the behavior during a partition, then compare with what the current store actually guarantees.
- Implement a lease-plus-fencing-token protocol for one exclusive resource, and test it with injected process pauses and clock jumps.
- Model a small coordination protocol (for example, dock arbitration with failover) in TLA+ and check its safety properties, then replay injected-fault scenarios in a seeded simulator.

**Related Topics**

- Consensus algorithms in depth (Raft, Multi-Paxos, Viewstamped Replication, Byzantine fault tolerance)
- Message passing and actor models
- Race conditions, deadlocks, and livelocks
- Event sourcing, CQRS, and the outbox pattern
- Distributed transactions, isolation levels, and snapshot isolation
- CRDT design and delta-state synchronization
- Clock synchronization (NTP, chrony, PTP, IEEE 802.1AS time-sensitive networking)
- Gossip protocols, membership, and failure detection
- Partitioning, sharding, and consistent hashing
- Distributed tracing and observability
- Formal verification with TLA+ and deterministic simulation testing
- Fault tolerance and safe-state design in robotic systems
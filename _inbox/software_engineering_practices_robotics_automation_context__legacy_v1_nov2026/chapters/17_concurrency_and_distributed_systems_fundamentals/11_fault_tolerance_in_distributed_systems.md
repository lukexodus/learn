## Fault Tolerance in Distributed Systems


### Overview

A distributed system is a set of independent processes, often running on separate machines or robots, that coordinate over an unreliable network to provide one service. Parts of such a system will fail. Machines crash, networks drop or delay messages, disks corrupt data, and software has bugs. **Fault tolerance** is the ability of a system to keep delivering correct service, possibly in a degraded form, despite such failures.

In robotics and automation, fault tolerance covers fleet managers, task allocators, perception pipelines, and control loops. It also determines how a machine behaves physically when its software or network misbehaves, because the consequences include collisions, dropped payloads, and stalled production lines.

**Key Points**

- Failures are normal events, not exceptions. Design for them from the start.
- Fault tolerance always rests on **redundancy** (of hardware, data, time, or software) plus a mechanism to **detect** failures and **recover** from them.
- Every fault-tolerance technique is correct only under a stated **failure model**. Know which faults you tolerate and which you do not.
- Stronger guarantees cost latency, throughput, and complexity, so apply them selectively.
- Fault tolerance for physical machines must include a defined **safe state** that does not depend on the network.

---

### Core Terminology

The following terms follow the classical dependability taxonomy.

| Term | Meaning | Example |
| --- | --- | --- |
| **Fault** | The underlying cause: a defect or abnormal condition | A flipped memory bit, a loose cable, a race condition |
| **Error** | A system state that deviates from the correct state, caused by a fault | A corrupted pose estimate in memory |
| **Failure** | An observable deviation of delivered service from the specification | A robot stops responding to velocity commands |

A fault may be **dormant** until activated, and it may produce an error that never becomes a failure if the error is detected and masked. Fault tolerance interrupts this chain (fault → error → failure) by detecting and handling errors before they reach the service boundary.

#### Dependability Attributes

| Attribute | Definition |
| --- | --- |
| **Availability** | Fraction of time the service is ready to serve requests |
| **Reliability** | Probability that the service runs continuously without failure for a given duration |
| **Safety** | Absence of catastrophic consequences for users and the environment |
| **Integrity** | Absence of improper state alteration |
| **Maintainability** | Ease of repair and modification |

#### Fail-Safe, Fail-Silent, Fail-Operational

| Mode | Behavior on failure | Typical robotics use |
| --- | --- | --- |
| **Fail-stop / fail-silent** | Component halts and produces no further output | Crashed node detected by missing heartbeats |
| **Fail-safe** | System transitions to a state that prevents harm, even at the cost of service | Mobile robot stops with controlled deceleration |
| **Fail-operational** | System continues with full or reduced function | Redundant localization allows the mission to continue |

---

### Fault and Failure Models

Every protocol assumes a model. A protocol proven for crash faults does not automatically survive Byzantine behavior.

#### Fault Classes by Behavior

| Model | Description | Example |
| --- | --- | --- |
| **Crash (fail-stop)** | Process halts permanently and never acts wrongly | Power loss, process kill |
| **Crash-recovery** | Process halts and may restart, possibly losing volatile state | Robot controller reboot |
| **Omission** | Process or channel fails to send or receive some messages | Wi-Fi packet loss, full queues |
| **Timing** | Responses arrive outside the specified time bound | Scheduling delay, network congestion |
| **Byzantine (arbitrary)** | Process behaves arbitrarily, including maliciously or inconsistently | Faulty sensor reporting different values to different consumers, compromised node, memory corruption |

The models are ordered by severity: crash faults are a subset of omission faults, which are a subset of timing faults, which are a subset of Byzantine faults.

#### Fault Classes by Duration

- **Transient:** occurs once and disappears (a cosmic-ray bit flip, a brief radio fade).
- **Intermittent:** appears and disappears repeatedly (a loose connector, marginal signal).
- **Permanent:** persists until repair (a dead motor driver).

#### Network Partitions

A **partition** splits nodes into groups that cannot communicate, although each group continues to run. Partitions are dangerous because each side may conclude the other has crashed and continue operating independently ("split brain").

#### Timing Assumptions

| System model | Assumption | Consequence |
| --- | --- | --- |
| **Synchronous** | Known upper bounds on message delay and processing time | Timeouts give perfect failure detection (rare in practice) |
| **Asynchronous** | No bounds on delay | A crashed process cannot be distinguished from a slow one |
| **Partially synchronous** | Bounds exist but are unknown, or hold only after some unknown time | The realistic model for most deployed systems |

**Fischer–Lynch–Paterson (FLP) impossibility result:** in a purely asynchronous system, no deterministic algorithm can guarantee consensus if even one process may crash. Practical protocols (Paxos, Raft) preserve **safety** (never decide inconsistently) under all conditions and guarantee **liveness** (eventually decide) only when the system behaves synchronously enough for long enough, using timeouts or randomization.

**CAP theorem:** during a network partition, a replicated system must choose between **consistency** (linearizable behavior) and **availability** (every non-failed node answers). Outside partitions the trade-off shifts to latency versus consistency (often summarized as PACELC). The theorem's terms are specific, so designs are rarely a simple "CP or AP" label in practice.

---

### Quantifying Fault Tolerance

#### Availability and MTBF/MTTR

For a repairable component with mean time between failures $MTBF$ and mean time to repair $MTTR$, steady-state availability is:

$$A = \frac{MTBF}{MTBF + MTTR}$$

Reducing $MTTR$ (fast detection, automated restart, hot standbys) is often cheaper than increasing $MTBF$.

| Availability | Downtime per year (approx.) |
| --- | --- |
| 99% | 3.65 days |
| 99.9% | 8.76 hours |
| 99.99% | 52.6 minutes |
| 99.999% | 5.26 minutes |

#### Composition

For independent components with availabilities $a_i$:

**Series** (all must work):

$$A_{series} = \prod_{i=1}^{n} a_i$$

**Parallel** (any one suffices):

$$A_{parallel} = 1 - \prod_{i=1}^{n} (1 - a_i)$$

**k-out-of-n** (at least $k$ of $n$ identical components with availability $a$ must work):

$$A_{k/n} = \sum_{j=k}^{n} \binom{n}{j} a^{j} (1-a)^{n-j}$$

**Example**

A fleet-manager service requires a majority of its replicas, each with availability $a = 0.99$, assuming independent failures.

For $n = 3$ (need $k = 2$):

$$A = 3(0.99)^2(0.01) + (0.99)^3 \approx 0.029403 + 0.970299 = 0.999702$$

For $n = 5$ (need $k = 3$):

$$A = \binom{5}{3}(0.99)^3(0.01)^2 + \binom{5}{4}(0.99)^4(0.01) + (0.99)^5 \approx 0.99999$$

**Output**

| Configuration | Availability |
| --- | --- |
| Single node | 99% |
| 3 replicas, majority required | about 99.97% |
| 5 replicas, majority required | about 99.999% |

**Conclusion:** these figures assume **independent** failures. Correlated failures (shared power feed, same software bug, same rack switch, same bad deployment) dominate in practice, so real availability is lower. Spread replicas across independent **failure domains** (power, network, rack, site) and stagger software rollouts.

---

### Redundancy Strategies

| Type | Idea | Examples |
| --- | --- | --- |
| **Hardware (space)** | Duplicate components | Dual power supplies, redundant IMUs, RAID, dual radios |
| **Information** | Add data to detect or correct errors | Checksums, CRC, ECC memory, erasure coding |
| **Time** | Repeat the operation | Retries, re-execution after a transient fault |
| **Software** | Independent implementations or diversity | N-version programming, recovery blocks, diverse algorithms |

#### Triple Modular Redundancy and Voting

Triple modular redundancy (TMR) runs three copies and votes. One arbitrarily faulty copy is masked by the other two. For scalar sensor data, the **median** of three values stays within the range of correct readings even if one value is arbitrarily wrong.

```python
def tmr_median(a: float, b: float, c: float, tol: float):
    """Return (voted_value, at_least_two_agree)."""
    lo, mid, hi = sorted((a, b, c))
    agreeing = sum(1 for x in (lo, mid, hi) if abs(x - mid) <= tol)
    return mid, agreeing >= 2

value, healthy = tmr_median(1.02, 1.03, 57.0, tol=0.1)
print(value, healthy)
```

**Output**

```text
1.03 True
```

The voter itself is a single point of failure unless it is also redundant or simple enough to verify rigorously. Software diversity is only useful if the versions fail independently, which is not guaranteed [Unverified in general; empirical studies report correlated failures in independently written software].

---

### Failure Detection

A system cannot recover from a failure it has not noticed. In asynchronous or partially synchronous systems, detection is necessarily **unreliable**: a slow node can be falsely suspected, and a crashed node is detected only after a delay.

#### Properties (Chandra–Toueg)

- **Completeness:** every crashed process is eventually suspected by correct processes.
- **Accuracy:** correct processes are not (or eventually not) suspected.

Consensus is solvable in a partially synchronous system using a detector that is eventually accurate and complete. Real detectors approximate this with tunable timeouts.

#### Heartbeats and Timeouts

- **Push heartbeats:** each node periodically announces "I am alive."
- **Pull / ping:** a monitor queries nodes and waits for replies.
- **Gossip-based detection:** nodes exchange liveness tables with random peers, spreading suspicion without a central monitor.

A fixed timeout trades detection time against false positives. Use **monotonic clocks** for timeout logic, because wall-clock time can jump due to synchronization adjustments.

#### Phi Accrual Failure Detector

Instead of a binary alive/dead verdict, an accrual detector outputs a continuous **suspicion level** $\varphi$ that the application compares against thresholds. Given the history of heartbeat inter-arrival times, let $P_{later}(t)$ be the probability that a heartbeat arrives more than $t$ seconds after the previous one. Then:

$$\varphi(t) = -\log_{10}\!\big(P_{later}(t)\big)$$

A value $\varphi = 8$ means the estimated chance of a false suspicion is about $10^{-8}$ under the model. Systems such as Apache Cassandra use this approach with a configurable threshold.

```python
import math
import time
from collections import deque


class PhiAccrualDetector:
    """Simplified phi accrual detector assuming normally distributed intervals."""

    def __init__(self, window: int = 100, min_std: float = 0.05,
                 threshold: float = 8.0):
        self.intervals = deque(maxlen=window)
        self.last = None
        self.min_std = min_std
        self.threshold = threshold

    def heartbeat(self, now: float | None = None) -> None:
        now = time.monotonic() if now is None else now
        if self.last is not None:
            self.intervals.append(now - self.last)
        self.last = now

    def phi(self, now: float | None = None) -> float:
        now = time.monotonic() if now is None else now
        if self.last is None or len(self.intervals) < 2:
            return 0.0
        n = len(self.intervals)
        mean = sum(self.intervals) / n
        var = sum((x - mean) ** 2 for x in self.intervals) / n
        std = max(math.sqrt(var), self.min_std)
        elapsed = now - self.last
        # P(interval > elapsed) for a normal distribution
        p_later = 0.5 * math.erfc((elapsed - mean) / (std * math.sqrt(2)))
        return -math.log10(max(p_later, 1e-300))

    def suspect(self, now: float | None = None) -> bool:
        return self.phi(now) >= self.threshold


# Simulated heartbeats arriving every 1.0 s
d = PhiAccrualDetector()
for i in range(20):
    d.heartbeat(now=float(i))
last = 19.0
for dt in (1.0, 1.2, 1.3):
    print(f"t+{dt:.1f}s  phi={d.phi(now=last + dt):.2f}  suspect={d.suspect(now=last + dt)}")
```

**Output**

Approximate values for a mean interval of 1.0 s and the minimum standard deviation of 0.05 s:

```text
t+1.0s  phi=0.30  suspect=False
t+1.2s  phi=4.50  suspect=False
t+1.3s  phi=9.00  suspect=True
```

The normal-distribution assumption is a modeling choice. Heavy-tailed delay on wireless links can make it optimistic, so tune thresholds with measured data.

---

### Replication

Replication keeps copies of state or computation on multiple nodes so that losing some does not lose the service.

#### Replication Models

| Model | How it works | Strengths | Weaknesses |
| --- | --- | --- | --- |
| **Primary-backup (passive)** | One primary handles requests and ships state or log to backups; a backup is promoted on failure | Simple, backups can be cheap | Failover delay, split-brain risk without fencing |
| **Active replication / state machine replication (SMR)** | All replicas apply the same ordered commands deterministically | Fast failover, no state transfer on failure | Requires determinism and total order (consensus) |
| **Multi-leader** | Several nodes accept writes and synchronize | Write availability across sites | Conflict resolution needed |
| **Leaderless (quorum)** | Clients read and write to multiple replicas directly | No failover step, tolerates slow nodes | Weaker consistency, repair needed |

**State machine replication:** if every replica starts in the same state and applies the same deterministic commands in the same order, all replicas stay identical. A consensus protocol supplies the agreed order (the replicated log).

#### Quorums

With $N$ replicas, a write must reach $W$ replicas and a read must contact $R$ replicas.

$$R + W > N$$

guarantees that every read quorum overlaps every write quorum, so a read sees at least one replica holding the latest acknowledged write (given version comparison). Requiring also

$$W > \frac{N}{2}$$

ensures two concurrent writes cannot both be accepted by disjoint quorums.

| $N$ | Majority quorum | Crash faults tolerated |
| --- | --- | --- |
| 3 | 2 | 1 |
| 5 | 3 | 2 |
| 7 | 4 | 3 |

#### Synchronous vs Asynchronous Replication

| Mode | Acknowledgment | Durability on primary crash | Latency |
| --- | --- | --- | --- |
| Synchronous | After replicas confirm | No acknowledged writes lost | Higher |
| Asynchronous | Immediately | Recent writes can be lost | Lower |
| Semi-synchronous | After at least one replica confirms | Bounded loss | Medium |

#### Split Brain, Leases, and Fencing

If a primary is paused (long garbage collection, VM freeze, network stall) and a new primary is elected, the old primary may resume and act on stale authority. Two defenses work together:

- **Leases:** authority expires after a fixed duration unless renewed, so a paused leader loses authority without being told.
- **Fencing tokens:** each new leadership term gets a monotonically increasing number. Storage and actuators reject requests carrying a lower token than the highest they have seen.

```mermaid
sequenceDiagram
    participant L1 as Leader (term 4)
    participant S as Shared resource
    participant L2 as New leader (term 5)
    L1->>S: write(token=4)
    S-->>L1: ok (highest token = 4)
    Note over L1: Long pause, lease expires
    L2->>S: write(token=5)
    S-->>L2: ok (highest token = 5)
    Note over L1: Resumes, unaware of expiry
    L1->>S: write(token=4)
    S-->>L1: rejected (4 < 5)
```

For physical actuators, the same idea applies: a motor controller that accepts commands only from the highest known controller epoch prevents a stale planner from driving a robot.

---

### Consensus

Consensus lets a group of nodes agree on a value (a leader identity, the next log entry, a configuration) despite failures.

#### Properties

- **Agreement:** no two correct nodes decide different values.
- **Validity:** the decided value was proposed by some node.
- **Termination:** every correct node eventually decides (liveness, subject to FLP).

#### Fault Thresholds

| Fault model | Minimum replicas for $f$ faults | Example protocols |
| --- | --- | --- |
| Crash | $n \ge 2f + 1$ | Paxos, Raft, Zab, Viewstamped Replication |
| Byzantine | $n \ge 3f + 1$ | PBFT and descendants |

Byzantine tolerance requires more replicas and more message rounds, so it is typically reserved for settings with untrusted participants or safety-critical voting. Crash-fault protocols are the norm for trusted infrastructure.

#### Raft in Brief

Raft decomposes consensus into leader election, log replication, and safety.

- Time is divided into **terms**. Each term has at most one leader.
- Nodes start as **followers**. If a follower hears nothing from a leader for a randomized **election timeout**, it becomes a **candidate**, increments the term, and requests votes.
- A candidate that gathers votes from a majority becomes **leader** and sends periodic heartbeats (empty append-entries messages).
- The leader appends client commands to its log, replicates them, and marks an entry **committed** once a majority stores it. Committed entries are applied to the state machine.
- **Election restriction:** a node grants its vote only to a candidate whose log is at least as up to date as its own, which ensures a new leader holds all committed entries.

The original Raft paper suggests election timeouts on the order of 150–300 ms and requires the heartbeat interval to be much smaller than the election timeout, which in turn must be much smaller than the mean time between failures.

```mermaid
stateDiagram-v2
    [*] --> Follower
    Follower --> Candidate: election timeout, no heartbeat
    Candidate --> Candidate: split vote, timeout, new term
    Candidate --> Leader: majority of votes
    Candidate --> Follower: discovers current leader or higher term
    Leader --> Follower: discovers higher term
```

**Practical guidance:** use an existing, well-tested implementation (for example etcd, Consul, or ZooKeeper) for coordination data such as leader election, configuration, and task-ownership records. Implementing consensus from scratch is error-prone, and subtle bugs are typically found only under fault injection.

---

### Recovery

Recovery restores a correct state after a failure.

#### Backward vs Forward Recovery

- **Backward recovery:** roll back to a previously saved consistent state (checkpoint) and re-execute.
- **Forward recovery:** move to a new correct state using knowledge of the error (for example, re-localizing a robot using a fresh sensor scan).

#### Write-Ahead Logging and Checkpointing

A **write-ahead log (WAL)** records each state change durably *before* applying it. After a crash, replay the log to rebuild state. Periodic **checkpoints** (snapshots) bound replay time, and entries before the checkpoint can be truncated.

```python
import json
import os


class TaskJournal:
    """Durable robot-task assignment table backed by an append-only log."""

    def __init__(self, path: str):
        self.path = path
        self.state: dict[str, str] = {}
        self._replay()
        self._fh = open(path, "a", encoding="utf-8")

    def _replay(self) -> None:
        if not os.path.exists(self.path):
            return
        with open(self.path, "r", encoding="utf-8") as fh:
            for line in fh:
                try:
                    rec = json.loads(line)
                except json.JSONDecodeError:
                    break  # torn tail write from a crash: ignore the remainder
                self._apply(rec)

    def _apply(self, rec: dict) -> None:
        if rec["op"] == "assign":
            self.state[rec["task"]] = rec["robot"]
        elif rec["op"] == "complete":
            self.state.pop(rec["task"], None)

    def append(self, rec: dict) -> None:
        self._fh.write(json.dumps(rec) + "\n")
        self._fh.flush()
        os.fsync(self._fh.fileno())   # durable before we apply and acknowledge
        self._apply(rec)


journal = TaskJournal("/tmp/tasks.log")
journal.append({"op": "assign", "task": "pick-17", "robot": "amr-03"})
journal.append({"op": "assign", "task": "pick-18", "robot": "amr-05"})
journal.append({"op": "complete", "task": "pick-17"})
print(journal.state)
```

**Output** (on the first run, and again after restarting the process, since the log is replayed):

```text
{'pick-18': 'amr-05'}
```

Production logs add per-record checksums and sequence numbers to detect corruption in the middle of the file. The durability of `fsync` depends on the filesystem and storage device, so verify it on the target hardware.

#### Distributed Checkpointing

If processes checkpoint independently, rolling one back may require rolling others back to keep the global state consistent, and the cascade can run back to the initial state (the **domino effect**).

| Approach | Description | Trade-off |
| --- | --- | --- |
| **Coordinated checkpointing** | Processes synchronize to record a consistent global state | Simple recovery, coordination overhead |
| **Uncoordinated checkpointing** | Each process checkpoints alone | Low overhead, domino effect risk |
| **Communication-induced** | Extra forced checkpoints driven by message patterns | Avoids domino effect, variable overhead |
| **Message logging** | Log received messages so a restarted process can replay deterministically | Requires determinism |

**Chandy–Lamport snapshot algorithm** records a consistent global state without stopping the system: an initiator records its local state and sends **marker** messages on all outgoing channels. On first receiving a marker, a process records its state and forwards markers, then records messages that arrive on each channel before that channel's marker. The algorithm assumes reliable FIFO channels.

---

### Reliable Interaction Patterns

Most production fault tolerance lives in how components call each other.

#### Timeouts and Deadlines

Every remote call needs a timeout, and deadlines should **propagate**: a request with 500 ms of total budget should not start a 400 ms downstream call after spending 300 ms. Unbounded waits turn a slow dependency into a hung caller.

#### Retries with Exponential Backoff and Jitter

Retries handle transient faults, but synchronized retries from many clients cause a **retry storm** that can overwhelm a recovering service. Use capped exponential backoff with randomization ("full jitter"):

$$delay_k = \mathrm{Uniform}\big(0,\ \min(cap,\ base \cdot 2^{k})\big)$$

```python
import random
import time


def retry_with_backoff(op, *, attempts=5, base=0.1, cap=5.0,
                       deadline_s=10.0,
                       retryable=(TimeoutError, ConnectionError)):
    """Retry an idempotent operation with capped exponential backoff and full jitter."""
    start = time.monotonic()
    for attempt in range(attempts):
        try:
            return op()
        except retryable:
            if attempt == attempts - 1:
                raise
            sleep = random.uniform(0, min(cap, base * 2 ** attempt))
            if time.monotonic() - start + sleep > deadline_s:
                raise
            time.sleep(sleep)


calls = {"n": 0}

def flaky_request():
    calls["n"] += 1
    if calls["n"] < 3:
        raise TimeoutError("no reply")
    return "ack"

print(retry_with_backoff(flaky_request), "after", calls["n"], "calls")
```

**Output**

```text
ack after 3 calls
```

Retry only **idempotent** operations (or ones made idempotent with a request ID), and only for errors that are plausibly transient. Retrying a non-idempotent command such as "dispense item" can execute it twice.

#### Idempotency

An operation is idempotent if applying it multiple times has the same effect as applying it once. For commands that are not naturally idempotent, attach a unique **command ID** and let the receiver deduplicate.

```python
class CommandReceiver:
    def __init__(self):
        self.processed: dict[str, str] = {}   # command_id -> result

    def handle(self, command_id: str, action) -> str:
        if command_id in self.processed:
            return self.processed[command_id]  # replay the original result
        result = action()
        self.processed[command_id] = result
        return result
```

The deduplication table needs bounded retention, persistence if the receiver can restart, and atomicity with the action's effect, otherwise a crash between the action and the record can still duplicate it.

#### Delivery Semantics

| Semantics | Mechanism | Risk |
| --- | --- | --- |
| **At-most-once** | Send without retry | Message may be lost |
| **At-least-once** | Retry until acknowledged | Duplicates |
| **Exactly-once (effective)** | At-least-once delivery plus idempotent or deduplicated processing | Requires durable dedup state; true exactly-once delivery over an unreliable network is not achievable, only exactly-once *effects* |

#### Circuit Breaker

A circuit breaker stops calling a dependency that is failing, giving it time to recover and letting callers fail fast.

```mermaid
stateDiagram-v2
    [*] --> Closed
    Closed --> Open: failures reach threshold
    Open --> HalfOpen: reset timeout elapsed
    HalfOpen --> Closed: trial call succeeds
    HalfOpen --> Open: trial call fails
```

```python
import time


class CircuitOpenError(RuntimeError):
    pass


class CircuitBreaker:
    """Not thread-safe; add a lock for concurrent use."""

    def __init__(self, failure_threshold: int = 5, reset_timeout: float = 10.0):
        self.failure_threshold = failure_threshold
        self.reset_timeout = reset_timeout
        self.state = "CLOSED"
        self.failures = 0
        self.opened_at = 0.0

    def call(self, fn, *args, **kwargs):
        now = time.monotonic()
        if self.state == "OPEN":
            if now - self.opened_at >= self.reset_timeout:
                self.state = "HALF_OPEN"    # allow a trial call
            else:
                raise CircuitOpenError("circuit open, failing fast")
        try:
            result = fn(*args, **kwargs)
        except Exception:
            self.failures += 1
            if self.state == "HALF_OPEN" or self.failures >= self.failure_threshold:
                self.state = "OPEN"
                self.opened_at = now
            raise
        self.failures = 0
        self.state = "CLOSED"
        return result
```

#### Other Isolation and Degradation Patterns

| Pattern | Purpose |
| --- | --- |
| **Bulkhead** | Separate resource pools (threads, connections, queues) per dependency so one failure cannot exhaust shared resources |
| **Load shedding** | Reject excess work early to protect latency for accepted work |
| **Rate limiting / backpressure** | Bound input rates; propagate "slow down" upstream instead of buffering unboundedly |
| **Hedged requests** | Send a duplicate request to another replica after a delay to cut tail latency (only for idempotent calls) |
| **Graceful degradation** | Serve reduced functionality (cached map, lower video resolution) when dependencies fail |
| **Fallbacks** | Use a default or stale value when fresh data is unavailable, with explicit staleness limits |

---

### Distributed Transactions and Consistency

#### Two-Phase Commit (2PC)

2PC coordinates an atomic commit across participants:

1. **Prepare:** the coordinator asks participants to vote. Each participant durably logs its vote and, if yes, promises it can commit.
2. **Commit/abort:** if all vote yes, the coordinator logs and broadcasts commit, otherwise abort.

**Weakness:** if the coordinator crashes after participants have voted yes but before they learn the outcome, participants are **blocked**, holding locks until the coordinator recovers. Mitigations include replicating the coordinator with consensus, or using consensus-based commit protocols.

#### Sagas

A **saga** breaks a long-running business transaction into local transactions, each with a **compensating action** that semantically undoes it. If step $k$ fails, the saga runs compensations for steps $k-1, \dots, 1$.

| Step | Action | Compensation |
| --- | --- | --- |
| 1 | Reserve robot | Release robot |
| 2 | Reserve dock slot | Release dock slot |
| 3 | Dispatch mission | Cancel mission, return robot to staging |

Sagas provide eventual atomicity, not isolation, so intermediate states are visible and compensations must be idempotent and retryable.

#### Convergent Replication

For data that must stay writable during partitions, **CRDTs** (conflict-free replicated data types) are designed so that concurrent updates merge deterministically, for example grow-only counters, last-writer-wins registers, and observed-remove sets. **Anti-entropy** (periodic background reconciliation such as Merkle-tree comparison) repairs replicas that diverged after missed updates. CRDTs suit shared maps of observations or status flags, but they cannot enforce invariants such as "exactly one robot owns this task."

---

### Fault Tolerance in Robotics and Automation

#### Layered Defense

```mermaid
flowchart TD
    F[Fault occurs] --> D{Detected locally?}
    D -- Yes --> L1[Layer 1: component level<br/>watchdog, retry, sensor voting]
    D -- No --> L2[Layer 2: node level<br/>heartbeat loss, supervisor restart]
    L1 -- Not resolved --> L2
    L2 -- Not resolved --> L3[Layer 3: system level<br/>failover, task reassignment, degraded mode]
    L3 -- Not resolved --> L4[Layer 4: physical safe state<br/>controlled stop, brake, hardware e-stop]
    L1 -- Resolved --> OK[Continue operation]
    L2 -- Resolved --> OK
    L3 -- Resolved --> OK
```

The innermost layers recover quickly and locally. The outermost layer, the physical safe state, must operate **independently of the network and of the software being protected**. A software heartbeat cannot replace a certified hardware safety function where regulations require one.

#### Robotics-Specific Mechanisms

| Concern | Technique |
| --- | --- |
| **Control-loop liveness** | Hardware or software watchdog timers that trigger a safe stop if the loop stalls |
| **Command freshness** | Timestamps and sequence numbers; reject stale velocity commands; hold-last-command timeout then stop |
| **Redundant sensing** | Multiple IMUs, wheel odometry plus LiDAR localization, median voting, consistency checks between independent estimates |
| **Node supervision** | Process supervisors (systemd, container orchestrators) restart crashed nodes; lifecycle nodes expose well-defined state transitions |
| **Fleet manager availability** | Replicated fleet manager with consensus-based leader election and durable task state |
| **Task ownership** | Leases on task assignment: if a robot stops renewing, the task returns to the pool |
| **Degraded modes** | Explicit state machine: nominal → degraded (reduced speed, larger safety margins) → minimal (stop and hold) |
| **Autonomy on isolation** | Each robot has a defined behavior when it cannot reach any coordinator |

#### Task Ownership with Leases

A coordinator assigns a task to a robot with a lease and a fencing epoch. The robot must renew the lease periodically. If renewal stops (robot crash, radio loss), the lease expires and the task is reassigned with a higher epoch. The original robot, if it is still alive but isolated, must stop executing when its own lease timer expires. Both sides therefore act on time-bounded authority, not on an assumption about the other side's state. This assumes bounded clock-rate drift between the robot and the coordinator, which is typically acceptable when lease durations are far larger than expected drift.

```python
import time


class TaskLease:
    def __init__(self, task_id: str, robot: str, epoch: int, duration_s: float):
        self.task_id, self.robot, self.epoch = task_id, robot, epoch
        self.duration_s = duration_s
        self.expires = time.monotonic() + duration_s

    def renew(self, epoch: int) -> bool:
        if epoch != self.epoch or self.expired():
            return False            # stale epoch or already expired: reject
        self.expires = time.monotonic() + self.duration_s
        return True

    def expired(self) -> bool:
        return time.monotonic() >= self.expires
```

The robot-side controller checks its local copy of the lease deadline each control cycle and transitions to hold or stop when it is past the deadline, without waiting to hear from the coordinator.

#### ROS 2 Liveliness and Deadline QoS

DDS QoS policies give middleware-level failure detection that complements application heartbeats. `Deadline` flags a missed publication rate. `Liveliness` with a lease duration flags a publisher that has stopped.

```python
from rclpy.duration import Duration
from rclpy.qos import (QoSProfile, ReliabilityPolicy, HistoryPolicy,
                       LivelinessPolicy)

heartbeat_qos = QoSProfile(
    history=HistoryPolicy.KEEP_LAST,
    depth=1,
    reliability=ReliabilityPolicy.BEST_EFFORT,
    deadline=Duration(seconds=0, nanoseconds=200_000_000),   # expect data every 200 ms
    liveliness=LivelinessPolicy.AUTOMATIC,
    liveliness_lease_duration=Duration(seconds=1),           # publisher considered dead after 1 s
)

# Event callbacks (module path depends on the ROS 2 distribution)
try:
    from rclpy.event_handler import SubscriptionEventCallbacks   # newer distributions
except ImportError:
    from rclpy.qos_event import SubscriptionEventCallbacks       # older distributions

def on_deadline_missed(event):
    print("deadline missed: heartbeat later than 200 ms")

def on_liveliness_changed(event):
    print(f"alive publishers: {event.alive_count}")

callbacks = SubscriptionEventCallbacks(
    deadline=on_deadline_missed,
    liveliness=on_liveliness_changed,
)
# node.create_subscription(String, 'robot/heartbeat', cb, heartbeat_qos,
#                          event_callbacks=callbacks)
```

Publisher and subscriber QoS must be compatible (for example, the publisher's offered deadline must not be longer than the subscriber's requested deadline). Support for individual QoS events varies by RMW implementation, so verify behavior on the middleware in use.

---

### Reference Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 340" width="760" height="340" role="img">
<title>Replicated Fleet Manager Across Failure Domains (svg_diagram)</title>
<rect x="0" y="0" width="760" height="340" fill="#ffffff" stroke="#999999" />
<text x="380" y="26" font-family="sans-serif" font-size="16" font-weight="bold" text-anchor="middle">Replicated Fleet Manager Across Failure Domains (svg_diagram)</text>
<rect x="30" y="50" width="220" height="150" rx="8" fill="#f1f3f4" stroke="#5f6368" stroke-dasharray="6,4" />
<text x="140" y="70" font-family="sans-serif" font-size="12" text-anchor="middle">Failure domain A (rack / power feed 1)</text>
<rect x="270" y="50" width="220" height="150" rx="8" fill="#f1f3f4" stroke="#5f6368" stroke-dasharray="6,4" />
<text x="380" y="70" font-family="sans-serif" font-size="12" text-anchor="middle">Failure domain B (rack / power feed 2)</text>
<rect x="510" y="50" width="220" height="150" rx="8" fill="#f1f3f4" stroke="#5f6368" stroke-dasharray="6,4" />
<text x="620" y="70" font-family="sans-serif" font-size="12" text-anchor="middle">Failure domain C (separate site or switch)</text>
<rect x="60" y="90" width="160" height="50" rx="6" fill="#e6f4ea" stroke="#188038" stroke-width="2" />
<text x="140" y="112" font-family="sans-serif" font-size="13" text-anchor="middle">Replica 1 (Leader)</text>
<text x="140" y="129" font-family="sans-serif" font-size="11" text-anchor="middle">term 7, log + state</text>
<rect x="300" y="90" width="160" height="50" rx="6" fill="#e8f0fe" stroke="#3367d6" />
<text x="380" y="112" font-family="sans-serif" font-size="13" text-anchor="middle">Replica 2 (Follower)</text>
<text x="380" y="129" font-family="sans-serif" font-size="11" text-anchor="middle">log + state</text>
<rect x="540" y="90" width="160" height="50" rx="6" fill="#e8f0fe" stroke="#3367d6" />
<text x="620" y="112" font-family="sans-serif" font-size="13" text-anchor="middle">Replica 3 (Follower)</text>
<text x="620" y="129" font-family="sans-serif" font-size="11" text-anchor="middle">log + state</text>
<line x1="220" y1="115" x2="300" y2="115" stroke="#188038" stroke-width="2" />
<line x1="460" y1="115" x2="540" y2="115" stroke="#188038" stroke-width="2" />
<text x="260" y="108" font-family="sans-serif" font-size="10" text-anchor="middle">append</text>
<text x="500" y="108" font-family="sans-serif" font-size="10" text-anchor="middle">append</text>
<text x="380" y="170" font-family="sans-serif" font-size="11" text-anchor="middle">Entry committed when a majority (2 of 3) has stored it</text>
<rect x="250" y="250" width="260" height="44" rx="6" fill="#fef7e0" stroke="#f9ab00" />
<text x="380" y="270" font-family="sans-serif" font-size="13" text-anchor="middle">Robot fleet (clients)</text>
<text x="380" y="286" font-family="sans-serif" font-size="11" text-anchor="middle">lease renewal, task requests, heartbeats</text>
<line x1="300" y1="250" x2="150" y2="142" stroke="#555555" stroke-width="2" />
<text x="190" y="215" font-family="sans-serif" font-size="11" text-anchor="middle">requests to leader</text>
<line x1="380" y1="250" x2="380" y2="142" stroke="#555555" stroke-dasharray="5,4" />
<text x="430" y="232" font-family="sans-serif" font-size="11" text-anchor="start">redirect or retry with backoff on leader change</text>
<text x="380" y="326" font-family="sans-serif" font-size="11" text-anchor="middle">Solid lines: active paths. Dashed lines: fallback paths after failover.</text>
</svg>

---

### Testing Fault Tolerance

Untested recovery paths are the most likely to fail when needed. Validate them deliberately.

#### Fault Injection Techniques

| Technique | What it exercises |
| --- | --- |
| **Process kill / restart** | Crash and crash-recovery handling, state reload from the WAL |
| **Network emulation** (delay, jitter, loss, partition) | Timeouts, retries, leader election, split-brain defenses |
| **Clock manipulation** | Lease logic, timeout reliance on wall-clock time |
| **Resource exhaustion** (CPU, memory, disk full) | Load shedding, backpressure, graceful degradation |
| **Dependency failure** | Circuit breakers, fallbacks, bulkheads |
| **Corrupted or truncated data files** | Checksums, torn-write handling |
| **Byzantine input** (out-of-range sensor values, malformed messages) | Input validation, voting, plausibility checks |

#### Linux Examples

```bash
# Emulate a degraded link: 100 ms delay, 30 ms jitter, 5% loss
sudo tc qdisc add dev eth0 root netem delay 100ms 30ms loss 5%

# Emulate a full partition toward a peer (drop all traffic to that address)
sudo iptables -A OUTPUT -d 10.0.0.12 -j DROP

# Freeze a process (simulates a long pause), then resume
kill -STOP <pid>
sleep 15
kill -CONT <pid>

# Clean up
sudo tc qdisc del dev eth0 root
sudo iptables -D OUTPUT -d 10.0.0.12 -j DROP
```

`kill -STOP` is especially valuable: it reproduces the "paused leader wakes up later" scenario that lease and fencing logic must survive.

#### Methodology

- **Chaos engineering:** run controlled experiments in production-like environments with a stated steady-state hypothesis (for example, "no task is lost and no robot stops for more than 5 s when one replica dies"), then inject faults and check the hypothesis.
- **Linearizability and invariant checking:** record operation histories under faults and verify them against the specification (Jepsen-style testing).
- **Deterministic simulation:** run the distributed logic in a simulator with controlled scheduling, message delay, and fault injection so failures are reproducible from a seed.
- **Hardware-in-the-loop:** for robots, inject faults at the signal level (disconnect a sensor, stall a bus) and verify physical safe-state behavior.
- **Game days:** rehearse operational recovery procedures with the team, not only the software.

---

### Observability for Fault Tolerance

Fault-tolerant systems hide failures from users, which also hides them from operators unless they are instrumented.

- **Metrics:** failure-detector suspicion levels, leader changes per hour, replication lag, retry and circuit-breaker state counts, queue depths, request latency percentiles (p50, p99, p99.9).
- **Structured logs** with correlation IDs that follow a request or mission across nodes.
- **Distributed tracing** to locate which hop added latency or failed.
- **Alerts on masked failures:** a cluster running with 2 of 3 replicas is still "up" but has lost its safety margin and needs repair.
- **SLOs and error budgets** turn availability targets into operational decisions about when to ship versus stabilize.

---

### Design Checklist

1. **State the failure model:** which faults (crash, omission, partition, Byzantine) and how many simultaneous failures are tolerated.
2. **Identify single points of failure** in hardware, software, network, power, and operations (credentials, certificates, DNS).
3. **Choose redundancy** and place replicas in independent failure domains.
4. **Define detection:** heartbeat periods, timeouts, and suspicion thresholds tuned from measured network behavior.
5. **Define recovery** and target $MTTR$: automatic restart, failover, rollback, re-synchronization.
6. **Make operations idempotent** and attach request IDs.
7. **Bound everything:** timeouts, retries, queues, and memory.
8. **Protect against split brain** with quorums, leases, and fencing tokens.
9. **Define safe states** for each failure, implemented independently of the network where physical harm is possible.
10. **Test with fault injection** and rehearse recovery.
11. **Monitor masked failures** and alert when redundancy is depleted.

---

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Assuming independent failures | Real availability far below the calculated figure | Spread across failure domains, stagger deployments, test for common-cause faults |
| No timeouts on remote calls | One slow dependency hangs callers and cascades | Timeouts and propagated deadlines everywhere |
| Immediate, synchronized retries | Retry storms amplify outages | Capped exponential backoff with jitter, retry budgets |
| Retrying non-idempotent operations | Duplicate physical or financial effects | Idempotency keys, deduplication with durable state |
| Using wall-clock time for timeouts and leases | Breaks on clock jumps | Monotonic clocks, generous lease margins |
| Even number of replicas in a quorum system | No benefit over one fewer replica; tie risk | Use odd cluster sizes (3, 5, 7) |
| Split brain after failover | Two leaders issue conflicting commands | Majority quorum, leases, fencing tokens |
| Treating a timeout as proof of a crash | Double execution when the node was only slow | Fence the old owner before reassigning its work |
| Health checks that only test "process is running" | Hung or degraded nodes stay in rotation | Deep health checks that exercise critical paths |
| Unbounded queues | Memory exhaustion and unbounded latency under overload | Bounded queues, backpressure, load shedding |
| Untested failover | Failover fails when first needed | Regular fault injection and game days |
| Network-dependent safety function | Unsafe motion on link loss | Independent hardware or local safety layer, safe state on isolation |
| Rolling back without a consistent snapshot | Domino effect or inconsistent state | Coordinated checkpoints or message logging |

---

**Conclusion**

Fault tolerance in distributed systems is the discipline of making correctness and service continuity explicit assumptions about failure rather than accidents of good luck. It combines a precise failure model, redundancy across independent failure domains, unreliable-but-tunable failure detection, replication with consensus for agreed state, durable recovery mechanisms, and disciplined interaction patterns such as timeouts, jittered retries, idempotency, and circuit breakers. For robots and automated machinery, these software techniques sit on top of a physical safe state that holds even when the software and network do not. Every mechanism remains unproven until it is exercised by deliberate fault injection.

**Related Topics**

- Consensus protocols in depth: Paxos, Multi-Paxos, Raft log compaction and membership changes
- Byzantine fault tolerance: PBFT, HotStuff, and trust models
- Consistency models: linearizability, sequential, causal, eventual
- CRDTs and conflict resolution strategies
- Distributed tracing and observability pipelines
- Chaos engineering and Jepsen-style verification
- Functional safety standards for machinery and mobile robots
- ROS 2 lifecycle nodes, managed nodes, and supervision trees
- Leader election and service discovery with etcd, Consul, or ZooKeeper
- Time, clocks, and ordering in distributed systems (logical and vector clocks)
## Network Failure Modes and Partition Handling


### Overview

A network connecting distributed components, whether a datacenter LAN, a factory Wi-Fi, or a radio mesh between robots, is not a reliable wire. Messages are lost, delayed, duplicated, reordered, and corrupted. Links fail in one direction only. Whole groups of nodes become unreachable from each other while each group keeps running. **Partition handling** is the set of design decisions that determine what a system does while such splits exist and how it converges when they heal.

For robots and automated machinery, the stakes are physical. A partition does not only risk inconsistent data. It can leave two planners commanding one robot, two robots entering the same aisle, or a robot waiting indefinitely on a coordinator that is gone.

**Key Points**

- The network is an unreliable medium. Design every interaction assuming any message can be lost, delayed, duplicated, or reordered.
- From inside a node, **a slow peer, a crashed peer, a dead link, and a partition look identical**: silence. Timeouts produce suspicion, never proof.
- During a partition, a replicated system must choose between **consistency** and **availability** for the affected operations (CAP). The choice can differ per operation.
- Partition handling has three phases: **detect**, **operate safely while split**, and **reconcile on heal**. Designs that skip the third phase corrupt state.
- Exclusive physical resources need protection at the resource itself (leases and fencing), not only at a coordinator that may be unreachable.
- Every robot needs a locally enforced safe behavior that does not depend on any remote party.

---

### Taxonomy of Network Failures

#### Message-Level Failures

| Failure | Description | Typical cause | Consequence for software |
| --- | --- | --- | --- |
| **Loss (omission)** | A message never arrives | Radio fade, congestion drop, full queue, interference | Requests time out, state updates missing |
| **Delay** | A message arrives late, possibly after its usefulness | Queueing, retransmission, scheduling, roaming gap | Stale commands, false failure suspicion |
| **Duplication** | The same message arrives more than once | Retransmission, retries after a lost acknowledgment, multipath | Repeated side effects unless idempotent |
| **Reordering** | Messages arrive in a different order than sent | Multiple paths, retransmission, UDP | Older state overwrites newer state |
| **Corruption** | Bits change in transit | Noise, faulty hardware | Usually caught by checksums, but weak checksums can miss errors [Unverified for any specific link layer] |
| **Truncation and fragmentation loss** | A large message loses one fragment | Best-effort fragmentation (for example large DDS samples over UDP) | The entire message is lost if any fragment is lost |

#### Link-Level Failures

| Failure | Description | Notes |
| --- | --- | --- |
| **Link down** | Total loss of a link | Often detected quickly by link-layer signaling, but not always |
| **Gray failure (degraded link)** | The link works, but with high loss or latency | The hardest class to detect, because health checks that pass can coexist with unusable application performance |
| **Flapping** | The link alternates rapidly between up and down | Triggers repeated elections, route recalculation, and reconnect storms |
| **Asymmetric failure** | A can reach B but B cannot reach A | Causes one-sided failure detection and inconsistent membership views |
| **Bandwidth collapse** | Capacity drops sharply without disconnecting | Queues grow, latency balloons (bufferbloat) |
| **Black hole** | Packets are accepted and silently discarded | Common with misconfigured routing or firewall state loss |

#### Node-Level and Infrastructure Failures

| Failure | Description |
| --- | --- |
| **Crash and restart** | A process halts, possibly losing volatile state, and later returns |
| **Pause** | A process stops running for a while (garbage collection, suspended VM, blocked I/O, CPU starvation) then resumes unaware of the gap |
| **Clock jump or drift** | Wall-clock time moves suddenly or runs at a different rate than peers |
| **Switch, access point, or router failure** | Takes down every node behind it: a correlated failure |
| **Name-resolution or certificate failure** | Nodes are healthy and reachable, but cannot find or authenticate each other |
| **Misconfiguration** | Wrong VLAN, MTU mismatch, firewall rule, or multicast filtering, frequently a larger source of outages than hardware faults |

#### Wireless-Specific Failure Modes for Mobile Robots

- **Coverage holes and fading:** position-dependent signal nulls (metal racks, elevators, tunnels) produce predictable, repeatable dropouts along a route.
- **Roaming gaps:** a client switching access points can be silent for tens of milliseconds to several seconds, depending on configuration and hardware.
- **Interference and jamming:** shared unlicensed spectrum is contended. Intentional jamming can deny the link entirely.
- **Contention collapse:** too many stations on one channel raise latency and loss for everyone.
- **Multicast unreliability:** multicast and broadcast frames are typically sent at low rates without acknowledgment, which breaks discovery protocols.
- **Hidden nodes and body shadowing:** clients that cannot hear each other collide at the access point, and the robot's own chassis can block its antenna.

---

### Fundamental Limits

#### The Two Generals Problem

Two parties connected by an unreliable channel cannot reach **certain** common knowledge that they will both take an action, because the final acknowledgment could always be the message that gets lost. The practical consequence: no protocol over a lossy network can give both sides absolute certainty that the other received the last message. Systems instead use bounded retries, idempotent operations, and explicit handling of the "unknown outcome" state.

#### Indistinguishability of Failures

In a system with unbounded message delay, a crashed node cannot be told apart from a slow one. A **failure detector** therefore produces *suspicion*. Correct designs assume suspicion can be wrong and protect against acting on a false verdict (for example, by fencing a node before taking over its work).

#### FLP and Partial Synchrony

The Fischer, Lynch, and Paterson result shows that no deterministic protocol can guarantee consensus termination in a fully asynchronous system with even one crash fault. Practical systems assume **partial synchrony**: delays are bounded, but the bounds are unknown or hold only eventually. Protocols such as Raft and Paxos keep **safety** (no conflicting decisions) under any timing, and provide **liveness** (progress) only while the network is behaving well enough.

#### The CAP Theorem

When a network partition occurs, a replicated data service must sacrifice either:

- **Consistency (C):** every read sees the most recent write (linearizability), or
- **Availability (A):** every request to a non-failed node receives a non-error response.

Partition tolerance is not optional in any real network, so the practical question is: *which do you give up during a partition?* CAP's terms are narrow (specifically linearizability, and availability of every non-failed node), so real systems are rarely a clean "CP" or "AP" label.

**PACELC** extends the picture: if there is a **P**artition, choose **A** or **C**; **E**lse (normal operation), choose between **L**atency and **C**onsistency. Strong consistency costs round trips even when nothing is broken.

| Approach | During a partition | Suits |
| --- | --- | --- |
| **CP-leaning** | Minority side refuses writes (and possibly reads) | Task ownership, resource locks, configuration, anything that must not conflict |
| **AP-leaning** | Both sides keep accepting writes, reconcile later | Shared maps of observations, status flags, telemetry aggregation |

The choice is per data item, not per system. A fleet may run a CP-leaning task registry alongside an AP-leaning occupancy map.

---

### Partition Anatomy and Its Dangers

A **partition** divides nodes into groups that cannot communicate with each other, although each group continues to operate. Partitions can be:

- **Complete:** groups have no connectivity at all.
- **Partial:** node A reaches B and B reaches C, but A cannot reach C. Many protocols assume transitivity of connectivity and behave badly here.
- **Simplex (one-way):** traffic flows in one direction only.
- **Transient:** milliseconds to seconds, often self-healing, frequently the most common type in wireless fleets.

```mermaid
flowchart LR
    subgraph SideA[Partition A: majority, 3 of 5 nodes]
        A1[Coordinator 1 leader]
        A2[Coordinator 2]
        A3[Coordinator 3]
        RA[Robots 1 to 4]
    end
    subgraph SideB[Partition B: minority, 2 of 5 nodes]
        B1[Coordinator 4]
        B2[Coordinator 5]
        RB[Robots 5 to 8]
    end
    A1 -- replicates --- A2
    A2 -- replicates --- A3
    B1 -- replicates --- B2
    SideA -. link severed .- SideB
```

#### Split Brain

**Split brain** occurs when both sides of a partition conclude that the other has failed, and each continues to act as the sole authority. It is dangerous because each side's actions look locally valid.

| Consequence | Robotics example |
| --- | --- |
| Conflicting writes | Two planners each assign the same pick task to different robots |
| Duplicate side effects | Two dispatchers both send a robot to a charger |
| Resource double-booking | Two robots granted the same single-lane corridor |
| Divergent state | Two versions of the active map or configuration |
| Unsafe motion | A stale controller keeps commanding an actuator that a newer controller has taken over |

#### The Stale-Leader Problem

A node can also be **self-partitioned in time**: a paused leader resumes after a new leader has been elected and, unaware, continues to act. Partition handling must therefore cover pauses as well as link failures.

---

### Detection

#### Failure Detectors

- **Heartbeats (push):** nodes announce liveness periodically. Silence beyond a timeout produces suspicion.
- **Ping or probe (pull):** a monitor queries peers.
- **Indirect probing (SWIM-style):** if A cannot reach B, A asks other nodes to probe B. This distinguishes "A has a bad link" from "B is down", and it tolerates asymmetric failures.
- **Accrual detectors (phi accrual):** output a continuous suspicion level instead of a binary verdict, letting the application choose thresholds per action.
- **Lease and TTL expiry:** absence of renewal within a fixed duration implies loss of authority.

The trade-off is direct. A short timeout detects real failures quickly but causes false positives and flapping on a jittery network. A long timeout is stable but slow.

$$T_{detect} \approx T_{hb} \cdot k + J$$

where $T_{hb}$ is the heartbeat period, $k$ is the number of consecutive misses tolerated, and $J$ is network jitter (use a high percentile measured on the real network). This is a practical heuristic, not a standard [Inference].

#### Gray Failure Detection

Binary liveness checks miss degraded links. Use signals that reflect **application-level experience**:

- Round-trip time percentiles (p95, p99) rather than means.
- Packet loss rate over a sliding window.
- Application-level probes that exercise the real path (a small authenticated request, not only an ICMP ping).
- **Hysteresis:** require several consecutive bad samples to enter a degraded state and several good ones to leave it, to prevent flapping.

#### Clock Discipline

Use **monotonic clocks** for timeouts, heartbeats, and leases. Wall-clock time can step backward or forward during synchronization. Leases require only that clocks advance at roughly the same *rate*, not that they agree on the absolute time.

---

### Strategies During a Partition

```mermaid
flowchart TD
    P[Partition or suspected partition] --> Q{Operation type}
    Q -- Requires exclusive authority or global invariant --> C[Consistency first: need quorum or valid lease]
    Q -- Tolerates divergence, mergeable --> A[Availability first: accept locally, reconcile later]
    Q -- Physical actuation --> S[Safety first: local safe behavior, no remote dependency]
    C --> C1{Quorum reachable?}
    C1 -- Yes --> C2[Proceed]
    C1 -- No --> C3[Refuse or queue the operation, report unavailable]
    A --> A1[Accept write with version metadata]
    S --> S1[Degrade, hold, or stop per safety analysis]
```

#### Majority Quorum (Consistency First)

Only the side with a majority of voting members may make decisions. With $n$ voters the quorum size is $\lfloor n/2 \rfloor + 1$. Any two majorities intersect, so two sides of a partition cannot both be authoritative.

$$|Q_1| + |Q_2| > n \;\Rightarrow\; Q_1 \cap Q_2 \neq \emptyset$$

- The minority side must stop accepting decisions that require agreement. It may keep serving reads flagged as potentially stale.
- In a **3-way or finer split**, possibly **no** side has a majority, and the whole service stalls. That is correct behavior for a consistency-first design.
- Use an odd number of voters and place them in independent failure domains.

#### Leases and Fencing

A lease grants authority for a bounded time that the holder must renew. A **fencing token** is a number that increases with each new grant (a leadership term or key revision). Every resource rejects requests bearing a token lower than the highest it has seen.

- The lease ensures an isolated holder stops acting on its own once its local timer expires.
- The fence ensures that a holder who was paused, and never noticed its expiry, is rejected by the resource.

Use both. Leases alone depend on the clock-rate assumption, and fencing alone allows a stale holder to act until it sees a newer token.

**Example**

A resource-side gate that enforces the fence:

```python
class FencedResource:
    """Rejects commands from any epoch older than the newest one seen."""

    def __init__(self):
        self.highest_epoch = 0

    def execute(self, epoch: int, command: str) -> str:
        if epoch < self.highest_epoch:
            return f"REJECTED {command!r}: epoch {epoch} < {self.highest_epoch}"
        self.highest_epoch = epoch
        return f"EXECUTED {command!r} at epoch {epoch}"


door = FencedResource()
print(door.execute(3, "open gate"))
print(door.execute(4, "close gate"))      # new owner after failover
print(door.execute(3, "open gate"))       # old owner resumes after a pause
```

**Output**

```text
EXECUTED 'open gate' at epoch 3
EXECUTED 'close gate' at epoch 4
REJECTED 'open gate': epoch 3 < 4
```

#### Takeover Without Double Execution

When a robot stops responding, the coordinator cannot know whether it crashed, is slow, or is partitioned but still moving. Before reassigning its task:

1. Wait at least one full lease duration after the last confirmed renewal (so the robot's own timer has expired and it has stopped by its own rule).
2. Increment the task epoch so the old robot's later reports are rejected.
3. Reassign only then.

Reassigning the instant a timeout fires is the most common source of double execution.

#### Degraded and Autonomous Operation

Each robot should have an explicit state machine that reacts to link quality and coordinator reachability, independent of any remote command:

```mermaid
stateDiagram-v2
    [*] --> Nominal
    Nominal --> Degraded: link quality below threshold
    Degraded --> Nominal: link quality recovered, hysteresis satisfied
    Degraded --> Autonomous: coordinator lease expired
    Autonomous --> SafeHold: autonomy budget exhausted or unsafe condition
    Autonomous --> Reconciling: coordinator reachable again
    SafeHold --> Reconciling: coordinator reachable again
    Reconciling --> Nominal: state reconciled, current epoch learned
```

| State | Typical behavior |
| --- | --- |
| **Nominal** | Normal operation under coordinator direction |
| **Degraded** | Reduced speed, larger safety margins, no new non-urgent tasks |
| **Autonomous** | Complete the current committed task locally, avoid shared resources it cannot reserve, buffer results |
| **SafeHold** | Stop with controlled deceleration and hold, keep trying to reconnect |
| **Reconciling** | Re-learn the current epoch, flush buffered results, accept or drop stale assignments |

The autonomy budget (how long a robot may continue without contact) is a safety-analysis decision, not a networking one.

#### Store-and-Forward

Non-urgent data (logs, completed-task reports, map updates) is buffered locally in a bounded durable queue and uploaded after reconnection, with idempotency keys so a replay does not duplicate effects.

---

### Reconciliation After Healing

When a partition heals, nodes may hold divergent state. Options, in order of preference:

| Technique | How it works | Good for | Limits |
| --- | --- | --- | --- |
| **Avoid divergence** (majority-only writes) | Minority never accepted conflicting writes | Critical state | Minority unavailable during the split |
| **Last-writer-wins (LWW)** | Highest timestamp wins | Non-critical values | Discards concurrent updates. Depends on clock quality, so prefer logical or hybrid clocks |
| **Version vectors** | Track causal history per replica and detect concurrent updates | Detecting true conflicts | Application must resolve conflicts |
| **CRDTs** | Data types whose merge is commutative, associative, and idempotent | Counters, sets, flags, occupancy grids | Cannot enforce invariants such as "exactly one owner" |
| **Application-level merge** | Domain rules resolve conflicts | Task states, inventory | Must be designed and tested explicitly |
| **Anti-entropy** | Periodic background comparison (for example Merkle trees) repairs missed updates | Long-lived replicas | Convergence delay |
| **Operator review** | Flag irreconcilable conflicts | High-consequence records | Manual effort |

**Example**

A grow-only set CRDT for "zones reported blocked" merges by union. Both sides of a partition can keep adding entries, and merging after healing is safe in any order:

```python
class GSet:
    """Grow-only set: merge is set union (commutative, associative, idempotent)."""

    def __init__(self):
        self.items = set()

    def add(self, x):
        self.items.add(x)

    def merge(self, other: "GSet") -> "GSet":
        merged = GSet()
        merged.items = self.items | other.items
        return merged


side_a, side_b = GSet(), GSet()
side_a.add("aisle-3")
side_b.add("aisle-7")
side_b.add("aisle-3")

print(sorted(side_a.merge(side_b).items))
print(sorted(side_b.merge(side_a).items))   # same result in either order
```

**Output**

```text
['aisle-3', 'aisle-7']
['aisle-3', 'aisle-7']
```

A grow-only set never forgets, so "aisle-3 is clear again" cannot be expressed. Removal needs a richer type (for example an observed-remove set) or an application rule such as time-bounded entries.

**Reconciliation of physical state:** after a heal, the physical world has moved on. A robot that acted autonomously may be somewhere the coordinator did not plan. Reconciliation must include re-localization, re-validation of reservations, and dropping commands that were queued before the partition and are no longer valid.

---

### Designing Reliable Interactions

#### Timeouts and Deadlines

Every remote call needs a timeout. Propagate the remaining deadline across hops so a downstream call never outlives its caller's budget.

#### Retries with Backoff and Jitter

Synchronized retries create **retry storms** that keep a recovering service down. Use capped exponential backoff with full jitter:

$$delay_k = \mathrm{Uniform}\big(0,\ \min(cap,\ base \cdot 2^{k})\big)$$

**Example**

```python
import random
import time


def call_with_retries(op, attempts=5, base=0.1, cap=5.0, budget_s=10.0):
    """Retry a transient failure with capped exponential backoff and full jitter.
    Only use with idempotent operations."""
    start = time.monotonic()
    for k in range(attempts):
        try:
            return op()
        except (TimeoutError, ConnectionError):
            if k == attempts - 1:
                raise
            pause = random.uniform(0, min(cap, base * 2 ** k))
            if time.monotonic() - start + pause > budget_s:
                raise
            time.sleep(pause)


state = {"n": 0}

def unreliable():
    state["n"] += 1
    if state["n"] < 3:
        raise TimeoutError("no reply")
    return "ok"

print(call_with_retries(unreliable), "after", state["n"], "attempts")
```

**Output**

```text
ok after 3 attempts
```

#### Idempotency and Unknown Outcomes

A timeout does not mean the operation failed. It means the outcome is **unknown**: the request may have executed, and only the reply was lost. Safe handling:

- Attach a unique **command ID** to every non-idempotent request.
- The receiver stores processed IDs (durably if it can restart, with bounded retention) and returns the original result on a repeat.
- After a timeout, **query the outcome** (using the command ID) before retrying a consequential command.

**Example**

```python
class Dispatcher:
    def __init__(self):
        self.results = {}   # command_id -> result

    def handle(self, command_id: str, action) -> str:
        if command_id in self.results:
            return self.results[command_id]     # replay: do not execute twice
        result = action()
        self.results[command_id] = result
        return result


d = Dispatcher()
executed = []
act = lambda: (executed.append("dispatch amr-03") or "dispatched")

print(d.handle("cmd-001", act))
print(d.handle("cmd-001", act))      # retry after a lost reply
print(len(executed), "physical dispatch executed")
```

**Output**

```text
dispatched
dispatched
1 physical dispatch executed
```

For the deduplication to be airtight, recording the ID must be atomic with the action's effect. A crash between the two still allows a duplicate.

#### Delivery Semantics

| Semantics | Mechanism | Risk |
| --- | --- | --- |
| At-most-once | Send once, no retry | Loss |
| At-least-once | Retry until acknowledged | Duplicates |
| Effectively exactly-once | At-least-once plus idempotent or deduplicated processing | Needs durable deduplication state. Exactly-once *delivery* over an unreliable network is not achievable, only exactly-once *effects* |

#### Message Design for Lossy Links

- Prefer **state over events** for continuous data: send "current pose" repeatedly instead of "pose changed", so a lost message is repaired by the next one.
- Attach **sequence numbers and timestamps**. Drop messages older than the newest one seen for that stream.
- Keep messages **small** to avoid fragment-loss amplification.
- Use **latest-wins** queues (depth 1) for streams where stale data is worse than no data.
- Use **heartbeat plus timeout** for command freshness: if no fresh command arrives within the deadline, hold or stop.

#### Circuit Breakers and Backpressure

A circuit breaker stops calls to a failing dependency so callers fail fast and the dependency can recover. Bounded queues, load shedding, and explicit backpressure prevent a partition's aftermath (a burst of buffered traffic) from overloading the recovering service.

---

### Partition Handling for Specific Architectures

| Architecture | Partition behavior | Mitigation |
| --- | --- | --- |
| **Central coordinator (single)** | Robots on the far side lose direction entirely | Replicate the coordinator, give robots local autonomy |
| **Replicated coordinator (Raft/Paxos)** | Minority side stalls, majority continues | Place voters in separate failure domains, robots as clients that retry and redirect |
| **Leaderless quorum store** | Reads and writes succeed if enough replicas respond. Sloppy quorums trade consistency for availability | Read repair, anti-entropy, conflict resolution |
| **Peer-to-peer mesh swarm** | One sub-swarm per connected component | Soft-state leadership, deterministic merge rules, resource-side arbitration |
| **ROS 2 / DDS graph** | Discovery state diverges, nodes appear and disappear | Unicast peers or a discovery server, liveliness QoS, reconnect handling |
| **Cloud-backed fleet** | WAN outage isolates the site from the cloud | Edge autonomy, local decision authority, store-and-forward to the cloud |

---

### Network Partition Simulation

The following self-contained script models five coordinator nodes under a partition and shows that majority-quorum handling prevents split brain, while a naive "every group elects its own leader" policy produces two simultaneous leaders.

**Example**

```python
def components(nodes, links):
    """Connected components of an undirected graph."""
    seen, result = set(), []
    for n in nodes:
        if n in seen:
            continue
        stack, comp = [n], set()
        while stack:
            x = stack.pop()
            if x in comp:
                continue
            comp.add(x)
            stack.extend(b for a, b in links if a == x)
            stack.extend(a for a, b in links if b == x)
        seen |= comp
        result.append(comp)
    return result


def elect(nodes, links, majority_required):
    total = len(nodes)
    quorum = total // 2 + 1
    leaders = []
    for comp in components(nodes, links):
        if majority_required and len(comp) < quorum:
            continue                      # minority: no leader, refuses decisions
        leaders.append(min(comp))         # deterministic choice inside the group
    return leaders


nodes = [1, 2, 3, 4, 5]
healthy = [(1, 2), (2, 3), (3, 4), (4, 5)]
split_3_2 = [(1, 2), (2, 3), (4, 5)]          # partition {1,2,3} | {4,5}
split_2_2_1 = [(1, 2), (3, 4)]                # partition {1,2} | {3,4} | {5}

for name, links in [("healthy", healthy), ("3/2 split", split_3_2), ("2/2/1 split", split_2_2_1)]:
    print(f"{name:12s} naive leaders={elect(nodes, links, False)} "
          f"quorum leaders={elect(nodes, links, True)}")
```

**Output**

```text
healthy      naive leaders=[1] quorum leaders=[1]
3/2 split    naive leaders=[1, 4] quorum leaders=[1]
2/2/1 split  naive leaders=[1, 3, 5] quorum leaders=[]
```

**Reading the output**

- With the naive policy, the 3/2 split yields two leaders and the 2/2/1 split yields three: split brain.
- With majority-quorum handling, the 3/2 split keeps exactly one leader and the 2/2/1 split has none. The service stalls instead of diverging, which is the correct consistency-first behavior.
- The model ignores message timing, terms, and logs. It shows the quorum principle only.

---

### Reference Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 380" width="780" height="380" role="img">
<title>Partition-Tolerant Robot Fleet Layers (svg_diagram)</title>
<rect x="0" y="0" width="780" height="380" fill="#ffffff" stroke="#999999" />
<text x="390" y="24" font-family="sans-serif" font-size="16" font-weight="bold" text-anchor="middle">Partition-Tolerant Robot Fleet Layers (svg_diagram)</text>
<rect x="40" y="44" width="700" height="96" rx="8" fill="#f1f3f4" stroke="#5f6368" stroke-dasharray="6,4" />
<text x="390" y="62" font-family="sans-serif" font-size="12" text-anchor="middle">Infrastructure: quorum of coordinators (majority side decides)</text>
<rect x="70" y="76" width="180" height="50" rx="6" fill="#e6f4ea" stroke="#188038" stroke-width="2" />
<text x="160" y="97" font-family="sans-serif" font-size="13" text-anchor="middle">Coordinator (leader)</text>
<text x="160" y="115" font-family="sans-serif" font-size="11" text-anchor="middle">epoch issuer, lease grantor</text>
<rect x="300" y="76" width="180" height="50" rx="6" fill="#e8f0fe" stroke="#3367d6" />
<text x="390" y="97" font-family="sans-serif" font-size="13" text-anchor="middle">Coordinator (follower)</text>
<text x="390" y="115" font-family="sans-serif" font-size="11" text-anchor="middle">votes, replicates log</text>
<rect x="530" y="76" width="180" height="50" rx="6" fill="#e8f0fe" stroke="#3367d6" />
<text x="620" y="97" font-family="sans-serif" font-size="13" text-anchor="middle">Coordinator (follower)</text>
<text x="620" y="115" font-size="11" font-family="sans-serif" text-anchor="middle">votes, replicates log</text>
<rect x="290" y="166" width="200" height="36" rx="6" fill="#fef7e0" stroke="#f9ab00" />
<text x="390" y="189" font-family="sans-serif" font-size="12" text-anchor="middle">Unreliable wireless network</text>
<line x1="390" y1="140" x2="390" y2="166" stroke="#555555" stroke-width="2" />
<line x1="390" y1="202" x2="390" y2="236" stroke="#555555" stroke-dasharray="5,4" />
<rect x="40" y="236" width="700" height="124" rx="8" fill="#ffffff" stroke="#333333" />
<text x="390" y="254" font-family="sans-serif" font-size="12" text-anchor="middle">On each robot (enforced locally, independent of the network)</text>
<rect x="60" y="266" width="150" height="76" rx="6" fill="#fce8e6" stroke="#d93025" />
<text x="135" y="290" font-family="sans-serif" font-size="12" text-anchor="middle">Link monitor</text>
<text x="135" y="308" font-family="sans-serif" font-size="10" text-anchor="middle">RTT, loss, hysteresis</text>
<text x="135" y="324" font-family="sans-serif" font-size="10" text-anchor="middle">suspicion level</text>
<rect x="230" y="266" width="150" height="76" rx="6" fill="#fce8e6" stroke="#d93025" />
<text x="305" y="290" font-family="sans-serif" font-size="12" text-anchor="middle">Lease timer</text>
<text x="305" y="308" font-family="sans-serif" font-size="10" text-anchor="middle">monotonic clock</text>
<text x="305" y="324" font-family="sans-serif" font-size="10" text-anchor="middle">expiry stops motion</text>
<rect x="400" y="266" width="150" height="76" rx="6" fill="#fce8e6" stroke="#d93025" />
<text x="475" y="290" font-family="sans-serif" font-size="12" text-anchor="middle">Fencing gate</text>
<text x="475" y="308" font-family="sans-serif" font-size="10" text-anchor="middle">rejects stale epochs</text>
<text x="475" y="324" font-family="sans-serif" font-size="10" text-anchor="middle">and duplicate seq</text>
<rect x="570" y="266" width="150" height="76" rx="6" fill="#fce8e6" stroke="#d93025" />
<text x="645" y="290" font-family="sans-serif" font-size="12" text-anchor="middle">Mode state machine</text>
<text x="645" y="308" font-family="sans-serif" font-size="10" text-anchor="middle">Nominal, Degraded,</text>
<text x="645" y="324" font-family="sans-serif" font-size="10" text-anchor="middle">Autonomous, SafeHold</text>
<text x="390" y="374" font-family="sans-serif" font-size="11" text-anchor="middle">Solid: wired links. Dashed: wireless client link.</text>
</svg>

---

### Testing Network Failure Handling

Recovery paths that are never exercised usually fail the first time they are needed. Inject faults deliberately and assert invariants.

#### Fault Injection Toolkit (Linux)

```bash
# Delay, jitter, loss, and rate limit on an interface
sudo tc qdisc add dev eth0 root netem delay 100ms 30ms loss 5% rate 10mbit

# Packet duplication and reordering
sudo tc qdisc change dev eth0 root netem duplicate 2% reorder 10% delay 20ms

# Corruption
sudo tc qdisc change dev eth0 root netem corrupt 0.1%

# Full partition toward one peer (drop all traffic to and from it)
sudo iptables -A OUTPUT -d 10.0.0.12 -j DROP
sudo iptables -A INPUT  -s 10.0.0.12 -j DROP

# Asymmetric (one-way) partition: peer can hear us, we cannot hear it
sudo iptables -A INPUT -s 10.0.0.12 -j DROP

# Pause a process to simulate a long stall, then resume
kill -STOP <pid>; sleep 15; kill -CONT <pid>

# Cleanup
sudo tc qdisc del dev eth0 root
sudo iptables -D OUTPUT -d 10.0.0.12 -j DROP
sudo iptables -D INPUT  -s 10.0.0.12 -j DROP
sudo iptables -D INPUT  -s 10.0.0.12 -j DROP 2>/dev/null
```

`netem` on a wired interface does not reproduce radio-specific effects (contention, rate adaptation, roaming gaps), so also test on the real wireless network with robots moving at operating speed. Behavior of these tools varies by kernel version and distribution.

#### Scenario Matrix

| Scenario | Method | Invariant to verify |
| --- | --- | --- |
| Minority partition | Isolate one coordinator | Majority continues, minority makes no decisions |
| Majority loss | Stop or isolate two of three coordinators | Service stalls, robots enter safe behavior, no second leader appears |
| Asymmetric link | One-way drop rule | Membership views converge, no perpetual flapping |
| Paused leader | `SIGSTOP` beyond the election timeout | Old leader's commands are fenced out |
| Flapping link | Periodic up/down using a timer script | Bounded term growth, no reconnect storm, hysteresis holds |
| Robot roams during leader change | Move the robot across access points | Robot reconnects, learns the current epoch, drops stale work |
| Heal after long partition | Restore the link after minutes | Reconciliation produces one consistent state, stale commands discarded |
| Duplicate and reordered messages | `netem duplicate` and `reorder` | No duplicated physical effect, no regression to older state |
| Clock step | Change the wall clock on one node | Leases and timeouts unaffected (monotonic clocks) |

#### Invariants to Assert Automatically

- At most one holder of any exclusive resource at any instant (as observed by the resource).
- No command executes with an epoch lower than one the executor has already seen.
- No committed assignment is lost across a partition and heal cycle.
- Every robot reaches a safe state within its specified bound after coordinator contact is lost.

Additional methodology: record operation histories during fault injection and check them against a consistency model (Jepsen-style), use deterministic simulation with seeded faults for reproducibility, and run periodic game days that include operators.

---

### Observability

- **Metrics:** heartbeat round-trip percentiles, loss rate, suspicion levels, leader changes per hour, time without a leader, term growth rate, replication lag, retry and circuit-breaker counts, queue depths, fence rejections, time spent in each robot mode.
- **Alerts on masked failures:** a cluster operating on a bare majority still works but has no remaining margin.
- **Correlation:** structured logs with correlation IDs, and event timelines that join robot-side and coordinator-side views (clock skew complicates this, so also log monotonic offsets).
- **Partition detectors:** compare membership views across nodes. Disagreement between views is a signature of asymmetric or partial partitions.

---

### Design Checklist

1. List the **failure modes** you must survive: loss, delay, duplication, reordering, asymmetric links, pauses, partitions, clock steps.
2. Classify each piece of state as **consistency-first** or **availability-first**, and choose a mechanism for each.
3. Choose **voter placement** (odd count, separate failure domains) and keep mobile robots as clients.
4. Define **detection**: heartbeat periods, timeouts, hysteresis, and thresholds measured on the real network.
5. Protect exclusive authority with **leases plus fencing tokens**, checked at the receiving end.
6. Make operations **idempotent** with command IDs and handle **unknown outcomes** by querying before retrying.
7. Use **retries with capped exponential backoff and jitter**, and bound every queue.
8. Define the **robot mode state machine** and the **autonomy budget**, implemented locally and independent of the network.
9. Define **reconciliation** rules for each class of state, including physical state.
10. **Inject faults** for every scenario above and assert the invariants.
11. **Monitor** masked failures and alert when redundancy margins are gone.

---

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Treating a timeout as proof of failure | Double execution when the node was only slow | Fence the old owner and wait out the lease before reassigning |
| Assuming the network is reliable or symmetric | Protocols break on one-way and partial partitions | Indirect probing, test asymmetric faults |
| Partition-local leaders guarding exclusive resources | Two leaders grant the same resource | Resource-side fencing, majority-based authority |
| Even number of voters | No gain over one fewer voter, tie risk | Use 3, 5, or 7 |
| Wall-clock time for leases and timeouts | Clock steps expire or extend authority wrongly | Monotonic clocks |
| Health checks that only ping | Gray failures pass as healthy | Application-level probes, latency and loss percentiles |
| No hysteresis on link state | Flapping between modes, repeated elections | Require multiple consecutive samples to change state |
| Unbounded retries or buffers | Retry storms, memory exhaustion, overload after heal | Backoff with jitter, bounded queues, load shedding |
| Retrying non-idempotent commands | Duplicate physical actions | Command IDs with durable deduplication |
| Last-writer-wins on critical data | Silent loss of concurrent updates | Majority-only writes, version vectors, or explicit merge rules |
| Ignoring the reconcile phase | State diverges permanently after healing | Design and test merge and re-validation |
| Replaying queued commands after healing | Robot executes stale, now-unsafe motion | Expire commands by epoch and timestamp, discard on reconnect |
| Safety depends on the network | Unsafe motion when the link drops | Local safe-state behavior enforced independently of any remote party |
| Testing only the healthy path | First real partition exposes the bugs | Regular fault injection and game days |

---

**Conclusion**

Network failures are ordinary events, and a partition is simply the case in which they affect a whole group of nodes at once. Because silence cannot distinguish a crash from a delay or a split, robust systems never treat a timeout as proof. They decide per item whether to protect consistency (majority quorums, leases, fencing) or availability (local operation with mergeable state), make interactions idempotent, bound every retry and queue, and plan the reconcile phase as carefully as the detect and operate phases. For robot fleets this sits on top of a locally enforced safe behavior, so that physical safety never depends on the network being reachable. Every mechanism described here remains an assumption until it has been exercised by deliberate fault injection.

**Related Topics**

- Consensus protocols: Raft, Paxos, and quorum design
- Failure detectors: phi accrual and SWIM
- Consistency models: linearizability, causal, eventual
- CRDTs and version vectors
- Logical and hybrid logical clocks
- Distributed locks, leases, and fencing tokens
- Chaos engineering and Jepsen-style testing
- DDS and ROS 2 discovery, liveliness, and QoS under loss
- Delay-tolerant networking and store-and-forward messaging
- Functional safety for mobile robots and independent safety functions
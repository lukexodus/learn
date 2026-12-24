## Consensus and Leader Election for Robot Fleets


### Overview

A robot fleet is a distributed system in which some decisions must be made **once, consistently, and durably** even though machines crash, radios drop packets, and networks split. Examples: which coordinator is in charge, which robot owns a pick task, which robot may enter a shared aisle, and which map version is active.

- **Consensus** is the problem of getting a group of nodes to agree on a value despite failures.
- **Leader election** is a specialized consensus problem in which the agreed value is the identity of one node that acts with exclusive authority for some period.

Together they turn a set of unreliable machines into one dependable logical coordinator. For physical robots, a wrong answer has physical consequences: two coordinators commanding one robot, or two robots assigned to one narrow corridor.

**Key Points**

- Consensus gives **safety** (never two conflicting decisions) unconditionally, and **liveness** (eventually deciding) only when the network is stable enough for long enough.
- Majority quorums are the standard tool: $n = 2f + 1$ replicas tolerate $f$ crash faults.
- Put the voting members on a stable wired network. Treat mobile robots as **clients** of the quorum unless the fleet has no infrastructure at all.
- Leadership alone is not exclusion. Pair it with **leases** and **fencing tokens** so a paused or isolated former leader cannot keep acting.
- "Consensus" also names an unrelated control-theory technique (**average consensus**) used for agreeing on continuous quantities. The two solve different problems.
- Every robot needs a defined safe behavior when it cannot reach any coordinator. That behavior must not depend on the election succeeding.

---

### What Fleets Need to Agree On

| Decision | Why agreement matters | Typical mechanism |
| --- | --- | --- |
| Active coordinator identity | Two coordinators issue conflicting missions | Leader election with epochs |
| Task ownership | Two robots execute the same pick, or none does | Replicated state machine with leases |
| Shared-resource reservation (intersection, elevator, charger, narrow aisle) | Collisions, deadlock | Lock service with fencing, or local negotiation |
| Fleet configuration and map version | Robots navigate with inconsistent maps | Replicated configuration with versioned commits |
| Membership and health view | Wrong reassignments after a false failure verdict | Failure detection plus fencing before reassignment |
| Mission state (plans, waypoints already committed) | Lost or duplicated work after failover | Replicated log and snapshots |

Not every decision needs consensus. Telemetry, video, and pose streams tolerate loss and do not need agreement. Using a consensus protocol for them adds latency without benefit.

---

### Foundations

#### Failure Model and Timing

**Crash-fault** protocols assume a node either runs correctly or stops (and may restart with its durable state). **Byzantine** protocols also tolerate arbitrary or malicious behavior but need more replicas and message rounds. Most fleet coordinators assume crash faults.

**Partial synchrony** is the realistic timing model. Message delays and processing times are bounded, but the bounds are unknown or only hold after some unknown time. The **FLP impossibility result** shows that no deterministic protocol can guarantee both safety and termination in a fully asynchronous system with even one crash fault. Practical protocols (Paxos, Raft) stay safe under any timing and make progress only when timing is well behaved enough. They use timeouts and randomization to get there.

#### Quorum Intersection

A **quorum** is a subset of nodes large enough that any two quorums share at least one member. For $n$ nodes, majority quorums satisfy:

$$|Q_1| + |Q_2| > n \;\Rightarrow\; |Q_1 \cap Q_2| \ge 1$$

The shared member remembers the earlier decision and prevents a conflicting one. This single idea underlies Paxos, Raft, and most replicated coordination services.

#### Safety and Liveness

| Property | Meaning | Who guarantees it |
| --- | --- | --- |
| **Safety** | Nothing bad happens (no two leaders in one term, no conflicting committed values) | The protocol, under all timing |
| **Liveness** | Something good eventually happens (a leader is eventually elected, commands eventually commit) | The protocol plus a reasonably stable network |

During a partition or an overloaded radio link, a correct consensus system may **stall** but must not **lie**. Fleet software must be designed so that stalling is survivable.

---

### Problem Definitions

**Consensus** requires:

- **Agreement:** no two correct nodes decide differently.
- **Validity:** the decided value was proposed by some node.
- **Termination:** every correct node eventually decides (subject to FLP).

**Leader election** requires:

- **Election safety:** at most one leader per term (epoch). Stronger systems also guarantee at most one *effective* leader at any instant, which needs leases or fencing.
- **Liveness:** if a majority is connected and stable, some node becomes leader.
- **Stability:** a healthy leader is not replaced without cause. Needless elections waste time and can stall the fleet.

Leader election can be implemented by running consensus on "who is leader for term $t$." Replicated state machines, distributed locks, and atomic broadcast are all reducible to consensus.

#### Two Meanings of "Consensus"

|  | Distributed consensus | Average (continuous) consensus |
| --- | --- | --- |
| Agrees on | A discrete value or log order | A real-valued quantity (mean position, clock offset) |
| Faults handled | Crashes (or Byzantine, with more replicas) | Link failures that keep the graph connected; limited adversaries with special variants |
| Examples | Raft, Paxos | Rendezvous, formation control, distributed estimation |
| Result | Exact agreement, totally ordered | Asymptotic convergence |

Both appear in multi-robot literature, so check which one a paper or library means.

---

### Architecture Options

| Option | Description | Strengths | Weaknesses | Typical fit |
| --- | --- | --- | --- | --- |
| **Replicated central coordinator** | 3 or 5 wired replicas run Raft or Paxos. Robots are clients. | Simplest to reason about, strong consistency, mature tooling | Needs infrastructure and reachable coordinators | Warehouses, factories, campuses |
| **External coordination service** | Use etcd, ZooKeeper, or Consul for election, locks, and configuration | No custom protocol code | Operational dependency, tuning for the network | Most production fleets |
| **Robots as voters** | Robots themselves form the quorum | No fixed infrastructure | Mobile nodes make quorum unstable, partitions are frequent | Small teams, research prototypes |
| **Hybrid anchors** | A few fixed or stationary "anchor" nodes vote, other robots are clients or learners | Keeps the quorum stable without central servers | Anchors must be placed and powered | Outdoor sites, mines, construction |
| **Partition-local leaders** | Each connected component elects its own leader (for example, highest ID) | Works without any quorum, tolerates splits | Multiple leaders can coexist, so exclusive resources need separate protection | Swarms, disaster response |
| **Market-based or bundle auctions (e.g., CBBA)** | Robots bid for tasks and converge on conflict-free assignments | Fully decentralized task allocation | Not a general consensus service, weaker guarantees under partitions | Dynamic task allocation |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 360" width="760" height="360" role="img">
<title>Coordinator Quorum with Robot Clients (svg_diagram)</title>
<rect x="0" y="0" width="760" height="360" fill="#ffffff" stroke="#999999" />
<text x="380" y="24" font-family="sans-serif" font-size="16" font-weight="bold" text-anchor="middle">Coordinator Quorum with Robot Clients (svg_diagram)</text>
<rect x="40" y="44" width="680" height="120" rx="8" fill="#f1f3f4" stroke="#5f6368" stroke-dasharray="6,4" />
<text x="380" y="62" font-family="sans-serif" font-size="12" text-anchor="middle">Wired coordinator LAN (voting members in separate failure domains)</text>
<rect x="70" y="80" width="180" height="60" rx="6" fill="#e6f4ea" stroke="#188038" stroke-width="2" />
<text x="160" y="104" font-family="sans-serif" font-size="13" text-anchor="middle">Replica A (Leader)</text>
<text x="160" y="124" font-family="sans-serif" font-size="11" text-anchor="middle">term 7, lease holder</text>
<rect x="290" y="80" width="180" height="60" rx="6" fill="#e8f0fe" stroke="#3367d6" />
<text x="380" y="104" font-family="sans-serif" font-size="13" text-anchor="middle">Replica B (Follower)</text>
<text x="380" y="124" font-family="sans-serif" font-size="11" text-anchor="middle">votes, stores log</text>
<rect x="510" y="80" width="180" height="60" rx="6" fill="#e8f0fe" stroke="#3367d6" />
<text x="600" y="104" font-family="sans-serif" font-size="13" text-anchor="middle">Replica C (Follower)</text>
<text x="600" y="124" font-family="sans-serif" font-size="11" text-anchor="middle">votes, stores log</text>
<line x1="250" y1="110" x2="290" y2="110" stroke="#188038" stroke-width="2" />
<line x1="470" y1="110" x2="510" y2="110" stroke="#188038" stroke-width="2" />
<rect x="290" y="196" width="180" height="40" rx="6" fill="#fef7e0" stroke="#f9ab00" />
<text x="380" y="220" font-family="sans-serif" font-size="13" text-anchor="middle">Wi-Fi / 5G gateway</text>
<line x1="380" y1="164" x2="380" y2="196" stroke="#555555" stroke-width="2" />
<line x1="340" y1="236" x2="130" y2="290" stroke="#555555" stroke-dasharray="5,4" />
<line x1="370" y1="236" x2="300" y2="290" stroke="#555555" stroke-dasharray="5,4" />
<line x1="390" y1="236" x2="460" y2="290" stroke="#555555" stroke-dasharray="5,4" />
<line x1="420" y1="236" x2="630" y2="290" stroke="#555555" stroke-dasharray="5,4" />
<rect x="70" y="290" width="120" height="40" rx="20" fill="#ffffff" stroke="#333333" />
<text x="130" y="308" font-family="sans-serif" font-size="12" text-anchor="middle">Robot 1</text>
<text x="130" y="322" font-family="sans-serif" font-size="10" text-anchor="middle">client, fences epoch</text>
<rect x="240" y="290" width="120" height="40" rx="20" fill="#ffffff" stroke="#333333" />
<text x="300" y="308" font-family="sans-serif" font-size="12" text-anchor="middle">Robot 2</text>
<text x="300" y="322" font-family="sans-serif" font-size="10" text-anchor="middle">client, fences epoch</text>
<rect x="400" y="290" width="120" height="40" rx="20" fill="#ffffff" stroke="#333333" />
<text x="460" y="308" font-family="sans-serif" font-size="12" text-anchor="middle">Robot 3</text>
<text x="460" y="322" font-family="sans-serif" font-size="10" text-anchor="middle">client, fences epoch</text>
<rect x="570" y="290" width="120" height="40" rx="20" fill="#ffffff" stroke="#333333" />
<text x="630" y="308" font-family="sans-serif" font-size="12" text-anchor="middle">Robot N</text>
<text x="630" y="322" font-family="sans-serif" font-size="10" text-anchor="middle">client, fences epoch</text>
<text x="380" y="352" font-family="sans-serif" font-size="11" text-anchor="middle">Solid: wired links. Dashed: wireless client links (requests reach the current leader).</text>
</svg>

```mermaid
flowchart TD
    S[Start: what must be agreed?] --> Q1{Fixed, wired infrastructure available?}
    Q1 -- Yes --> Q2{Need exclusive authority or strongly consistent state?}
    Q1 -- No --> Q3{Can a few stable anchor nodes be deployed?}
    Q2 -- Yes --> A[Replicated coordinator: 3 or 5 voters on wired LAN, robots as clients]
    Q2 -- No --> B[Eventually consistent sharing or simple heartbeats]
    Q3 -- Yes --> C[Hybrid: anchor voters plus robot clients or learners]
    Q3 -- No --> Q4{Is exclusive authority required across partitions?}
    Q4 -- Yes --> D[Protect the resource itself: resource-side fencing, conservative local rules]
    Q4 -- No --> E[Partition-local leaders plus reconciliation on merge]
```

---

### Quorum Sizing

With $n$ voting replicas and majority quorums:

$$q = \left\lfloor \frac{n}{2} \right\rfloor + 1, \qquad f_{crash} = \left\lfloor \frac{n - 1}{2} \right\rfloor$$

| Replicas $n$ | Quorum $q$ | Crash faults tolerated |
| --- | --- | --- |
| 1 | 1 | 0 |
| 2 | 2 | 0 |
| 3 | 2 | 1 |
| 4 | 3 | 1 |
| 5 | 3 | 2 |
| 7 | 4 | 3 |

**Key observations**

- **Use odd sizes.** Four replicas tolerate the same single failure as three, and cost more.
- **Two replicas are worse than one for availability**: losing either stops the quorum. If only two machines are available, add a lightweight third voter ("witness") rather than trying to fail over automatically with two.
- **Larger is not always better.** Each extra voter adds write latency (more acknowledgments to wait for) and more failure modes. Three voters suffice for most single-site fleets, and five are common for multi-site deployments.
- **Place voters in separate failure domains** (power feed, rack, switch, site). Five replicas on one power strip tolerate nothing that matters.

**Byzantine tolerance** requires $n \ge 3f + 1$ with protocols such as PBFT. This is rarely justified unless participants are mutually untrusted (for example, multiple organizations sharing one fleet coordination layer).

---

### Raft

Raft is a crash-fault consensus protocol designed for understandability. It decomposes the problem into leader election, log replication, and safety.

#### Roles and Terms

- Every node is a **follower**, **candidate**, or **leader**.
- Time is divided into **terms**, numbered consecutively. A term begins with an election, and there is at most one leader per term.
- Every message carries the sender's term. A node that sees a higher term immediately adopts it and becomes a follower. A node rejects messages with a lower term.

The term acts as a **logical clock** and doubles as a natural **fencing epoch**.

#### Election

1. A follower that hears nothing from a leader for a randomized **election timeout** becomes a candidate, increments its term, votes for itself, and sends `RequestVote` to all others.
2. A node grants at most one vote per term, first come first served, and only if the candidate's log is **at least as up to date** as its own (compared by last log term, then log length).
3. A candidate that collects a majority becomes leader and immediately sends heartbeats to assert authority.
4. If no candidate wins (a **split vote**), timeouts expire again and a new term begins. Randomized timeouts make repeated splits improbable.

The up-to-date check is the **election restriction**. It guarantees that any elected leader already holds every committed entry.

#### Log Replication and Commit

- Clients send commands to the leader, which appends them to its log and replicates them via `AppendEntries`.
- An entry is **committed** once stored on a majority. Committed entries are applied to the state machine in log order.
- A leader counts replicas directly only for entries of its **own** term. Earlier-term entries become committed indirectly when a later entry commits. This rule avoids a subtle anomaly in which an old entry could be overwritten after appearing replicated.

#### Safety Properties

| Property | Statement |
| --- | --- |
| Election Safety | At most one leader is elected in a given term |
| Leader Append-Only | A leader never overwrites or deletes its own log entries |
| Log Matching | If two logs contain an entry with the same index and term, the logs are identical up to that index |
| Leader Completeness | A committed entry appears in the logs of all leaders of later terms |
| State Machine Safety | No two nodes apply different commands at the same log index |

#### Timing

The Raft paper states the timing requirement:

$$T_{broadcast} \ll T_{election} \ll MTBF$$

- $T_{broadcast}$: time to send messages to all nodes and receive replies.
- $T_{election}$: election timeout, randomized per node in a range such as $[T, 2T]$.
- $MTBF$: mean time between failures of a single node.

The randomization window must be much larger than typical message delay so that one candidate usually times out and wins before another starts. For reference, etcd defaults to a 100 ms heartbeat interval and a 1000 ms election timeout, with randomization between one and two times the election timeout (verify against the release in use). These defaults assume a low-latency server network. Do not stretch a Raft cluster across a lossy wireless link to "fix" connectivity. Keep voters on wired links, and tune timeouts from measured round-trip times.

#### Failover Time Model

$$T_{failover} \approx T_{detect} + T_{vote} + T_{redirect}$$

- $T_{detect}$: time until the first follower's election timer fires (measured from the last heartbeat it received).
- $T_{vote}$: about one round trip to a majority (more if a split vote occurs).
- $T_{redirect}$: time for clients (robots) to learn the new leader and reconnect, including client retry back-off.

**Example**

With a 1000 ms base timeout randomized uniformly in $[1000, 2000]$ ms and two surviving followers, the expected minimum of two independent uniform samples is:

$$E[\min] = 1000 + \frac{1000}{3} \approx 1333\ \text{ms}$$

Adding a round trip of a few milliseconds and client redirect delay gives a typical failover of roughly 1.5 to 3 seconds. Worst cases are longer after a split vote. This is a model-based estimate, not a measured figure. Actual values depend on configuration, load, and client behavior.

#### Pre-Vote and Check-Quorum

Two widely implemented refinements matter for fleets with flaky connectivity:

- **Pre-Vote:** before incrementing its term, a would-be candidate asks peers whether they *would* vote for it. A node that was isolated and kept timing out (inflating its term) therefore cannot force the healthy cluster to adopt a huge term and depose a stable leader when it reconnects.
- **Check-Quorum:** a leader that cannot reach a majority within an election timeout steps down instead of continuing to believe it is leader. This bounds how long a partitioned old leader considers itself in charge.

Support and naming vary by implementation, so verify the option names for the library in use.

#### Membership Changes and Snapshots

- **Membership changes** (replacing a coordinator replica) must not let two disjoint majorities exist during the transition. Raft handles this with **joint consensus** or single-server-at-a-time changes.
- **Non-voting members (learners)** replicate the log without counting toward quorum. They suit read replicas and replicas being caught up before promotion.
- **Snapshots** compact the log so it does not grow without bound and let a slow or new replica catch up from a recent state.
- Adding or removing a **robot** is usually just a change to application data in the replicated state, not a change to the consensus membership.

```mermaid
sequenceDiagram
    participant R as Robot (client)
    participant A as Replica A (leader, term 7)
    participant B as Replica B
    participant C as Replica C
    R->>A: renew lease (epoch 7)
    A->>B: AppendEntries
    A->>C: AppendEntries
    B-->>A: ack
    A-->>R: ok (committed)
    Note over A: Leader crashes or is isolated
    Note over B: Election timeout fires first
    B->>C: RequestVote (term 8)
    C-->>B: vote granted
    Note over B: Becomes leader of term 8, sends heartbeats
    R->>A: renew lease (no reply, timeout)
    R->>B: retry with backoff, learns leader
    B-->>R: ok (epoch 8)
    Note over R: Commands stamped epoch 7 are now rejected
```

---

### Paxos and Variants

**Single-decree Paxos** chooses one value with two phases:

1. **Prepare/Promise:** a proposer picks a unique, increasing proposal number $n$ and asks a majority of acceptors to promise not to accept proposals numbered below $n$. Acceptors reply with any value they have already accepted.
2. **Accept/Accepted:** the proposer proposes a value (the highest-numbered previously accepted value reported, otherwise its own) to a majority. Acceptors accept it unless they have since promised a higher number.

A value is chosen once a majority accepts it. Quorum intersection ensures a later proposer discovers any chosen value in phase 1.

**Multi-Paxos** elects a stable leader that performs phase 1 once and then runs only phase 2 for each log slot, which is essentially what Raft formalizes. **Flexible Paxos** observes that only the phase-1 and phase-2 quorums must intersect, not every pair of quorums, which permits smaller phase-2 quorums at the cost of larger phase-1 quorums.

Raft and Multi-Paxos provide equivalent guarantees in the crash-fault model. Raft is usually preferred for new implementations because of its clearer structure and abundant reference implementations.

---

### Election Simulation

The following Python script is a deterministic, tick-based model of election only (no log). It uses fixed timeouts instead of random ones so its output is reproducible. It demonstrates terms, majority votes, failover, loss of quorum, and a stale-term node rejoining.

**Example**

```python
class Node:
    def __init__(self, nid, timeout):
        self.id, self.timeout = nid, timeout   # fixed here; real Raft randomizes this
        self.term, self.voted_for = 0, None
        self.role, self.alive, self.elapsed = "follower", True, 0


class Cluster:
    def __init__(self, timeouts):
        self.nodes = [Node(i, t) for i, t in enumerate(timeouts)]
        self.n = len(self.nodes)
        self.majority = self.n // 2 + 1
        self.log = []

    @staticmethod
    def observe(node, term):
        """Adopt a newer term and step down."""
        if term > node.term:
            node.term, node.voted_for, node.role = term, None, "follower"

    def alive(self):
        return [x for x in self.nodes if x.alive]

    def crash(self, t, nid):
        self.nodes[nid].alive = False
        self.log.append(f"t={t:02d} node{nid} crashed")

    def recover(self, t, nid):
        x = self.nodes[nid]          # term and vote are durable across restarts
        x.alive, x.role, x.elapsed = True, "follower", 0
        self.log.append(f"t={t:02d} node{nid} recovered (term {x.term})")

    def start_election(self, t, cand):
        cand.term += 1
        cand.role, cand.voted_for, cand.elapsed = "candidate", cand.id, 0
        term, votes = cand.term, 1
        for m in self.alive():
            if m is cand:
                continue
            if term > m.term:                                   # newer term: grant
                self.observe(m, term)
                m.voted_for, m.elapsed = cand.id, 0
                votes += 1
            elif term == m.term and m.voted_for in (None, cand.id):
                m.voted_for, m.elapsed = cand.id, 0
                votes += 1
            else:                                               # reject, learn newer term
                self.observe(cand, m.term)
        if votes >= self.majority and cand.role == "candidate":
            cand.role = "leader"
        outcome = "LEADER" if cand.role == "leader" else "no quorum"
        self.log.append(f"t={t:02d} node{cand.id} starts election for term {term}: "
                        f"{votes}/{self.n} votes -> {outcome}")

    def tick(self, t):
        for leader in [x for x in self.alive() if x.role == "leader"]:   # heartbeats
            for m in self.alive():
                if m is leader or leader.role != "leader":
                    continue
                if leader.term >= m.term:
                    self.observe(m, leader.term)
                    m.role, m.elapsed = "follower", 0
                else:
                    self.observe(leader, m.term)                          # leader steps down
        for x in self.alive():                                            # election timers
            if x.role == "leader":
                continue
            x.elapsed += 1
            if x.elapsed >= x.timeout:
                self.start_election(t, x)


c = Cluster([5, 7, 9, 11, 13])
for t in range(1, 66):
    if t == 10: c.crash(t, 0)
    if t == 20: c.crash(t, 1)
    if t == 30: c.crash(t, 2)
    if t == 56: c.recover(t, 0)
    c.tick(t)

print("\n".join(c.log))
leader = [x for x in c.alive() if x.role == "leader"][0]
print(f"final leader: node{leader.id} (term {leader.term})")
```

**Output**

```text
t=05 node0 starts election for term 1: 5/5 votes -> LEADER
t=10 node0 crashed
t=15 node1 starts election for term 2: 4/5 votes -> LEADER
t=20 node1 crashed
t=27 node2 starts election for term 3: 3/5 votes -> LEADER
t=30 node2 crashed
t=39 node3 starts election for term 4: 2/5 votes -> no quorum
t=50 node3 starts election for term 5: 2/5 votes -> no quorum
t=56 node0 recovered (term 1)
t=60 node0 starts election for term 2: 1/5 votes -> no quorum
t=61 node3 starts election for term 6: 3/5 votes -> LEADER
final leader: node3 (term 6)
```

**Reading the output**

- Leadership survives two crashes because three of five nodes remain alive, which is still a majority.
- After the third crash only two of five nodes remain. Elections are attempted (term numbers keep rising) but **never succeed**, so the system stalls rather than electing a second, conflicting leader.
- When node 0 recovers with a stale term, its election attempt is rejected and it learns the current term from the others. Once a majority is reachable again, the election at term 6 succeeds.

**Limitations of the model:** it omits logs, persistence of votes to disk, message delay and loss, and Pre-Vote. A real implementation must durably store `term` and `voted_for` before replying to any vote request. Use a proven library for production.

---

### Leases and Fencing

A leader elected by consensus may still act after it has been replaced. A process can pause (garbage collection, suspended VM, blocked I/O, a long radio stall) and resume believing it is still in charge. Two complementary mechanisms close this gap.

- **Lease:** authority granted for a fixed duration that expires unless renewed. A leader that cannot renew must stop acting when its own local lease timer expires, without being told. Leases depend on **bounded clock rate drift** between parties (not synchronized wall clocks), so measure lease durations with monotonic clocks and leave a safety margin.
- **Fencing token:** a number that increases with each new leadership period (the Raft term, or a revision number from the coordination service). Every resource, robot, or actuator controller remembers the highest token it has seen and rejects lower ones.

Leases alone fail if the clock assumption fails. Fencing alone lets a stale leader act until a newer token is seen. Using both is the robust design.

**Example**

A robot-side gateway that enforces the fence before any command reaches the motion controller:

```python
class ActuatorGateway:
    """Accepts commands only from the highest-known leadership epoch."""

    def __init__(self):
        self.epoch = 0
        self.last_seq = 0

    def accept(self, epoch: int, seq: int, cmd: str) -> str:
        if epoch < self.epoch:
            return f"REJECT stale epoch {epoch} < {self.epoch}"
        if epoch > self.epoch:              # new leader: reset sequence tracking
            self.epoch, self.last_seq = epoch, 0
        if seq <= self.last_seq:
            return f"REJECT duplicate or reordered seq {seq}"
        self.last_seq = seq
        return f"ACCEPT {cmd!r} (epoch {epoch}, seq {seq})"


gw = ActuatorGateway()
print(gw.accept(4, 1, "goto A"))
print(gw.accept(4, 2, "goto B"))
print(gw.accept(5, 1, "goto C"))   # new leader
print(gw.accept(4, 3, "goto D"))   # old leader wakes up
print(gw.accept(5, 1, "goto C"))   # retransmission
```

**Output**

```text
ACCEPT 'goto A' (epoch 4, seq 1)
ACCEPT 'goto B' (epoch 4, seq 2)
ACCEPT 'goto C' (epoch 5, seq 1)
REJECT stale epoch 4 < 5
REJECT duplicate or reordered seq 1
```

The gateway's highest-seen epoch should be stored durably (or re-learned from the coordinator on boot) so a robot restart does not reset the fence. A fence does not stop a malicious node holding valid credentials. That is a Byzantine scenario.

---

### Off-the-Shelf Coordination Services

Writing a correct consensus implementation is difficult. Use an existing service for leader election, locks, and small critical data.

| Service | Election primitive | Fencing token source |
| --- | --- | --- |
| **etcd** (Raft) | `election` and `lock` recipes built on leases and key revisions | Revision of the leader key (monotonic) |
| **ZooKeeper** (Zab) | Ephemeral sequential znodes | `zxid` or znode sequence number |
| **Consul** (Raft) | Sessions with KV `acquire` or `consul lock` | `ModifyIndex` or lock index |
| **Kubernetes** | `Lease` objects (`coordination.k8s.io/v1`) with `holderIdentity`, `leaseDurationSeconds`, `renewTime` | Not provided automatically, so add your own epoch |

**ZooKeeper recipe:** each candidate creates an ephemeral, sequential node under an election path. The candidate with the lowest sequence number is leader. Every other candidate watches only its immediate predecessor, which avoids a thundering herd when the leader disappears.

**etcd command-line election** (flags and defaults vary by version, so check `etcdctl elect --help`):

```bash
# Campaign: blocks until this process wins, then holds leadership while it runs
etcdctl --endpoints="$ENDPOINTS" elect fleet/coordinator "coordinator-a"

# Observe: print the current leader
etcdctl --endpoints="$ENDPOINTS" elect fleet/coordinator --listen
```

Leadership here is tied to a lease with a time-to-live, so a crashed campaigner loses leadership after the lease expires. The election key's revision can be used as a fencing token by downstream systems.

**Operational guidance**

- Run the coordination cluster on wired links with dedicated resources, separate from the robot Wi-Fi.
- Robots should connect as clients with retry and exponential back-off with jitter, so a leader change does not produce a thundering herd of reconnects.
- Authenticate and encrypt peer and client traffic (mutual TLS) so a rogue machine cannot join or disrupt the cluster.

---

### Replicated State Machine for Fleet State

**State machine replication** keeps identical copies of a state machine on every replica by applying the same commands in the same order (the order comes from the consensus log). The state machine must therefore be **deterministic**: given the same state and command, it produces the same result on every replica, every time.

Consequences for fleet logic:

- Never read the local clock, random numbers, or environment variables inside `apply`. Put timestamps and IDs into the command when the leader proposes it.
- Guard against clock differences between successive leaders by using a monotonic maximum of proposed timestamps.
- Keep the state small. Replicate assignments and leases, not sensor streams.

**Example**

```python
from dataclasses import dataclass, field


@dataclass
class FleetState:
    owners: dict = field(default_factory=dict)   # task -> (robot, epoch, lease_expiry)
    next_epoch: int = 1
    clock: float = 0.0                           # monotonic max of leader-stamped times

    def apply(self, cmd: dict) -> dict:
        """Deterministic: depends only on current state and the command."""
        self.clock = max(self.clock, cmd["ts"])
        now, task = self.clock, cmd["task"]
        cur = self.owners.get(task)
        if cmd["op"] == "assign":
            if cur and cur[2] > now:
                return {"ok": False, "reason": "owned"}
            epoch, self.next_epoch = self.next_epoch, self.next_epoch + 1
            self.owners[task] = (cmd["robot"], epoch, now + cmd["lease_s"])
            return {"ok": True, "epoch": epoch}
        if cmd["op"] == "renew":
            if cur and cur[0] == cmd["robot"] and cur[1] == cmd["epoch"] and cur[2] > now:
                self.owners[task] = (cur[0], cur[1], now + cmd["lease_s"])
                return {"ok": True}
            return {"ok": False, "reason": "not owner or expired"}
        return {"ok": False, "reason": "unknown op"}


s = FleetState()
print(s.apply({"op": "assign", "task": "pick-17", "robot": "amr-03", "ts": 100.0, "lease_s": 10}))
print(s.apply({"op": "assign", "task": "pick-17", "robot": "amr-05", "ts": 105.0, "lease_s": 10}))
print(s.apply({"op": "renew",  "task": "pick-17", "robot": "amr-03", "epoch": 1, "ts": 108.0, "lease_s": 10}))
print(s.apply({"op": "assign", "task": "pick-17", "robot": "amr-05", "ts": 119.0, "lease_s": 10}))
```

**Output**

```text
{'ok': True, 'epoch': 1}
{'ok': False, 'reason': 'owned'}
{'ok': True}
{'ok': True, 'epoch': 2}
```

The per-task `epoch` issued at assignment acts as a fencing token. The robot stamps its reports with it, and the coordinator (and any shared resource) rejects a report carrying an outdated epoch after reassignment.

---

### Decentralized Approaches for Infrastructure-Poor Fleets

When no stable wired quorum exists (mines, outdoor construction, swarms), robots must coordinate directly over an ad hoc mesh. The guarantees are weaker, and the design must say so explicitly.

#### Classical Leader Election Algorithms

| Algorithm | Idea | Assumptions and limits |
| --- | --- | --- |
| **Bully** | A node that detects leader failure contacts higher-ID nodes. If none reply, it becomes leader. | Needs reliable failure detection. False suspicion or partitions produce multiple leaders. |
| **Ring (Chang-Roberts / LCR)** | IDs circulate around a logical ring. The maximum ID wins. | Needs a stable ring, and any member failure breaks it. |
| **FloodMax** | Each node repeatedly broadcasts the largest ID it has seen. After a number of rounds equal to the network diameter, all nodes in a connected static graph know the maximum. | Requires a known diameter or termination detection. Mobility needs soft-state handling. |

For mobile meshes, treat leadership as **soft state**: the leader keeps announcing itself with an increasing sequence number, and followers expire the claim if announcements stop. A partition then yields **one leader per connected component**. That is acceptable for advisory roles (route broker, map aggregator) but not for exclusive physical authority. Protect exclusive resources at the resource itself (a charger, door, or elevator that arbitrates its own access and uses fencing), rather than through a global leader.

When two components merge, define a deterministic winner (for example, highest `(epoch, node ID)` pair) and reconcile state, using mergeable data structures where possible.

#### Consensus-Based Task Allocation

Algorithms such as the **Consensus-Based Bundle Algorithm (CBBA)** let each robot bid on tasks locally and then exchange winning bids with neighbors until conflicts are resolved. The result is a conflict-free assignment without a central allocator. Solution quality and convergence guarantees depend on the score function and network connectivity assumptions (see the original paper for the conditions). CBBA decides assignments, not a fault-tolerant shared log, so it does not replace a consensus service for state that must survive any single failure.

#### Average Consensus

For continuous quantities, each robot repeatedly nudges its value toward its neighbors':

$$x_i(k+1) = x_i(k) + \epsilon \sum_{j \in \mathcal{N}_i} \big(x_j(k) - x_i(k)\big)$$

In vector form, with graph Laplacian $L$:

$$x(k+1) = (I - \epsilon L)\,x(k)$$

For a connected, undirected graph the states converge to the average of the initial values if

$$0 < \epsilon < \frac{1}{\Delta_{max}}$$

where $\Delta_{max}$ is the maximum node degree. The convergence rate is governed by the algebraic connectivity $\lambda_2(L)$: the error shrinks roughly like $(1 - \epsilon\lambda_2)^k$. Sparse or weakly connected meshes converge slowly.

**Example**

Three robots in a line (robot 1 is linked to robot 2, robot 2 is linked to robot 3), initial values $[0, 6, 12]$, $\epsilon = 0.25$ (valid because $\Delta_{max} = 2$):

| Iteration $k$ | $x_1$ | $x_2$ | $x_3$ |
| --- | --- | --- | --- |
| 0 | 0 | 6 | 12 |
| 1 | 1.5 | 6 | 10.5 |
| 2 | 2.625 | 6 | 9.375 |
| 3 | 3.46875 | 6 | 8.53125 |

The sum is preserved at every step, so the values converge to the initial mean of 6. Typical uses are agreeing on a rendezvous point or averaging distributed estimates. Plain average consensus is **not** robust to malicious or arbitrarily faulty participants. Resilient variants (for example, W-MSR) tolerate a bounded number of adversaries but need graph connectivity conditions that are stricter than plain connectivity.

---

### Byzantine Faults and Security

Crash-fault protocols trust every participant. Consider these threats and their mitigations:

| Threat | Effect | Mitigation |
| --- | --- | --- |
| Rogue node joins the quorum or claims leadership | Conflicting commands | Mutual TLS, certificate-based membership, network segmentation |
| Compromised robot sends false state | Corrupted shared state, bad reassignments | Validate and range-check reports, sign messages, keep robots as clients rather than voters |
| Replayed old commands | Stale actions executed | Epoch and sequence numbers checked by the receiver, signed and timestamped commands |
| Radio jamming | Quorum unreachable, stall | Safe-state behavior independent of the coordinator, redundant links |
| Faulty leader that is authenticated but wrong | Bad decisions committed | Byzantine protocols (PBFT family, $n \ge 3f + 1$) if the risk justifies the cost |

Leader election and fencing defend against **accidents** (crashes, pauses, partitions), not against **adversaries** holding valid credentials.

---

### ROS 2 Integration Pattern

ROS 2 provides publish/subscribe, not leader election. A common pattern places the consensus cluster outside ROS 2 (for example, etcd) and exposes the current leader and epoch to robots through a bridge node. Each robot runs a **fencing gate** node between the network and its motion stack.

```python
import json
import rclpy
from rclpy.node import Node
from std_msgs.msg import String


class FencedCommandGate(Node):
    """Forwards fleet commands only if their epoch and sequence are current.
    Production code should use a custom .msg type and authenticated transport."""

    def __init__(self):
        super().__init__("fenced_command_gate")
        self.epoch, self.last_seq = 0, 0
        self.create_subscription(String, "fleet/command", self.on_command, 10)
        self.pub = self.create_publisher(String, "robot/accepted_command", 10)

    def on_command(self, msg: String):
        try:
            cmd = json.loads(msg.data)        # {"epoch": int, "seq": int, "body": ...}
            epoch, seq = int(cmd["epoch"]), int(cmd["seq"])
        except (ValueError, KeyError, TypeError):
            self.get_logger().warn("malformed command dropped")
            return
        if epoch < self.epoch:
            self.get_logger().warn(f"stale epoch {epoch} < {self.epoch}, rejected")
            return
        if epoch > self.epoch:
            self.epoch, self.last_seq = epoch, 0
        if seq <= self.last_seq:
            return
        self.last_seq = seq
        self.pub.publish(msg)


def main():
    rclpy.init()
    rclpy.spin(FencedCommandGate())


if __name__ == "__main__":
    main()
```

Design notes:

- Keep the gate on the robot, downstream of the radio, so a stale command is dropped before it reaches the controller.
- Use `BEST_EFFORT` QoS with small depth for streaming commands where only the latest matters. Use `RELIABLE` for assignments and state changes. Verify QoS compatibility between publishers and subscribers, as it varies by RMW implementation.
- A local **lease timer** in the robot's behavior layer should transition the robot to hold or stop when coordinator contact is lost past the lease, independent of any election.

---

### Worked Design Example

**Scenario:** 30 autonomous mobile robots in a warehouse, Wi-Fi connectivity, one site, tasks assigned by a fleet coordinator, and narrow aisles that two robots must never occupy at once.

1. **Quorum:** three coordinator replicas on the wired LAN, each on a separate power feed and switch. Robots are clients and never voters.
2. **Election:** use a standard Raft-based service or library. Start from its defaults (heartbeat 100 ms, election timeout 1000 ms) and adjust from measured wired round-trip times. Enable Pre-Vote and Check-Quorum if available.
3. **Task ownership:** replicated state machine with per-task epochs and lease durations (for example, 10 s lease, renewed every 3 s).
4. **Lease versus failover:** choose the lease so that

   $$T_{lease} > T_{failover,\,p99} + T_{renew}$$

   Otherwise a routine leader change causes every lease to expire at once. On takeover, the new leader grants a **grace period** equal to one lease duration before it reassigns any expired task, because it cannot tell whether a robot missed its renewals or merely could not reach the old leader.
5. **Fencing on the robot:** the fencing gate (above) rejects commands from older epochs. Reassignment of a task increments its epoch before the new robot is told, so the old robot's reports are rejected.
6. **Aisle exclusion:** the aisle reservation is a replicated lock with a fencing token. Additionally, each robot's local safety layer must verify physical clearance and never rely on the reservation alone.
7. **Robot behavior on isolation:** if the lease expires without renewal, the robot completes the current motion to a safe stopping point and holds. It does not claim new tasks until it reconnects and learns the current epoch.
8. **Observability:** alert on leader changes per hour, time without a leader, term growth rate (rapid growth signals flapping), replication lag, and the number of fence rejections.
9. **Validation:** kill the leader, freeze it with `SIGSTOP`, partition a single replica, partition two, and skew a clock, then check the invariants below.

**Conclusion:** the design isolates consensus on stable hardware, keeps mobile robots as clients, and layers leases and fencing on top so that authority transfers safely even though no component assumes perfect timing.

---

### Testing and Observability

#### Fault Injection Scenarios

| Scenario | Command or method | Invariant to check |
| --- | --- | --- |
| Leader crash | Kill the leader process | New leader within the expected window, no task lost or duplicated |
| Paused leader | `kill -STOP <pid>`, wait beyond the election timeout, then `kill -CONT <pid>` | Old leader's commands are rejected by the fence |
| Minority partition | Drop traffic to one replica with `iptables` | The majority side keeps working, the isolated replica makes no decisions |
| Majority loss | Stop two of three replicas | System stalls, robots enter their safe behavior, **no** split-brain leader appears |
| Flapping link | `tc qdisc ... netem` with loss and delay on one replica | Term growth stays bounded (with Pre-Vote), no repeated leader churn |
| Clock drift | Skew one node's clock | Monotonic-clock lease logic still holds |
| Robot roaming | Move a robot between access points during a leader change | The robot reconnects, learns the new epoch, and does not act on a stale one |

```bash
# Freeze a process, then resume (simulates a long pause)
kill -STOP <pid>; sleep 15; kill -CONT <pid>

# Emulate a lossy, delayed link on a replica's interface
sudo tc qdisc add dev eth0 root netem delay 80ms 20ms loss 5%
sudo tc qdisc del dev eth0 root         # cleanup

# Inspect cluster state (etcd example; output format varies by version)
etcdctl --endpoints="$ENDPOINTS" endpoint status --write-out=table
```

**Invariants to assert automatically**

- At most one leader per term.
- No two robots hold an unexpired lease on the same task with the same epoch.
- Every command a robot executes carries the highest epoch that robot has observed.
- No committed assignment disappears after failover.

Record operation histories during fault injection and check them against these properties (Jepsen-style checking). Deterministic simulation with seeded message delays and crashes makes failures reproducible.

#### Metrics

- Leader changes per hour and **time without a leader** (unavailability window).
- Current term and term growth rate.
- Replication lag and commit latency percentiles (p50, p99, p99.9).
- Client redirect and retry counts from robots.
- Fence rejections per robot (sudden spikes indicate a stale leader or a bug).

---

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Making robots voters in a roaming fleet | Quorum flaps as robots leave coverage | Wired voters, robots as clients or learners |
| Two-node coordinator with automatic failover | Split brain or no failover | Three voters or a witness |
| Leader election without fencing | A paused old leader keeps commanding robots | Epoch-checked commands at every receiver |
| Leases measured with wall-clock time | Clock jumps expire or extend leases wrongly | Monotonic clocks and safety margins |
| Lease shorter than failover time | Every lease expires during a routine leader change | $T_{lease} > T_{failover,\,p99} + T_{renew}$ plus a takeover grace period |
| Stretching consensus over a lossy Wi-Fi link | Spurious elections, long stalls | Keep voters on wired links, tune timeouts from measurements |
| Reassigning a task the moment a robot times out | Two robots execute the task | Fence or confirm the old owner has stopped before reassigning |
| Non-deterministic state machine | Replicas diverge | Move clocks, randomness, and IDs into the proposed command |
| Retrying non-idempotent commands across a failover | Duplicate physical actions | Command IDs and receiver-side deduplication |
| Implementing consensus from scratch | Subtle safety bugs found only under fault injection | Use etcd, ZooKeeper, Consul, or a proven Raft library |
| Partition-local leaders guarding exclusive resources | Two leaders grant the same aisle | Resource-side arbitration and fencing |
| Election success required for safety | Robots behave unsafely when the coordinator is unreachable | Local safe-state behavior independent of the coordinator |
| Not persisting term and vote | A restarted node votes twice in one term | Durable storage before replying to `RequestVote` |

---

**Conclusion**

Consensus and leader election let a robot fleet behave as one coherent system: one active coordinator, one owner per task, and one agreed configuration. The reliable pattern is a small majority-quorum cluster on stable wired infrastructure, robots as clients, and authority carried by leases and fencing epochs so stale actors are rejected no matter when they wake up. Decentralized and mesh-based fleets have to accept weaker guarantees, such as partition-local leaders and approximate agreement, and they must enforce exclusivity at the shared resource itself. In every design the robot keeps a locally enforced safe state, because consensus protects consistency, not physical safety.

**Related Topics**

- Raft log compaction, snapshots, and dynamic membership in depth
- Paxos family: Multi-Paxos, Flexible Paxos, EPaxos
- Byzantine fault tolerance: PBFT and HotStuff
- Distributed locks, leases, and fencing tokens
- Logical clocks, vector clocks, and hybrid logical clocks
- CRDTs for merging state after partitions
- Multi-robot task allocation: CBBA, auction and market-based methods
- Resilient average consensus (W-MSR) and graph robustness
- Linearizability checking and Jepsen-style testing
- Traffic management and deadlock avoidance for multi-robot navigation
- Safety standards for mobile robots and independent safety functions
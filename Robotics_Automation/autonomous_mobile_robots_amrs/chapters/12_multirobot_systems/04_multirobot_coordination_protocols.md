## Multi-Robot Coordination Protocols


A **multi-robot coordination protocol** is a precisely specified set of message types, state machines, timing rules, and decision procedures by which robots (and infrastructure or fleet services) agree on shared decisions: who does what, who moves when, who owns which resource, what the team believes about the world, and what to do when something fails. Where the earlier layers of a fleet stack answer *what* to compute (task allocation, path planning, traffic rules), coordination protocols answer *how the participants interact* to reach and keep those decisions despite delay, message loss, partial information, and faults. For Autonomous Mobile Robots (AMRs) they appear as reservation handshakes, auction rounds, leader election, consensus on shared state, formation and convoy maneuvers, rendezvous, handovers, and interoperability interfaces between vendors. Protocols sit in the coordination layer and never replace each robot's certified safety functions.

### 1. Coordination Concepts and Design Axes

**Key Points**

- **Coordination vs. cooperation vs. collaboration:** *Coordination* manages interdependence (avoid conflicts, sequence actions); *cooperation* involves a shared goal pursued jointly; *collaboration* adds explicit, mutually adapted joint action. Protocols are the mechanism for all three.
- **Explicit vs. implicit coordination:** Explicit protocols exchange messages; implicit ones rely on observation of others or the environment (stigmergy, conventions such as "keep right").
- **Design axes** that shape any protocol:

| Axis | Options | Consequence |
| --- | --- | --- |
| **Control locus** | Centralized, hierarchical, decentralized | Guarantees, scalability, failure modes |
| **Communication** | Broadcast, point-to-point, publish/subscribe, shared blackboard | Bandwidth, latency, discovery |
| **Synchrony** | Synchronous rounds, partially synchronous, asynchronous | Ability to bound decision time |
| **Failure model** | Crash, omission, Byzantine, network partition | Protocol complexity and redundancy |
| **State model** | Replicated state, single owner, event-sourced log | Consistency guarantees |
| **Timing** | Event-driven, periodic, time-triggered | Determinism, load |
| **Trust** | Homogeneous trusted team, multi-vendor, open | Authentication, validation of peer claims |

### 2. Communication Substrate

#### 2.1 Messaging Patterns

| Pattern | Description | Typical Protocol Use |
| --- | --- | --- |
| **Request/response** | Synchronous call and reply | Reservation requests, configuration, queries |
| **Publish/subscribe** | Topics with decoupled producers/consumers | State broadcast, event notification |
| **Streaming** | Long-lived channel | Telemetry, teleoperation |
| **Multicast/broadcast** | One-to-many | Discovery, emergency notices, auction announcements |
| **Shared data space (blackboard, tuple space)** | Replicated key-value store | Decentralized coordination, stigmergy |
| **Gossip** | Randomized peer exchange | Eventually consistent state spread, failure detection |

#### 2.2 Transports and Middleware

- **MQTT** (lightweight pub/sub with QoS levels 0/1/2), **AMQP**, **Kafka**, **NATS** for fleet/enterprise messaging.
- **DDS (Data Distribution Service)** with rich Quality-of-Service policies, used beneath ROS 2; discovery is convenient on a LAN but needs deliberate configuration over Wi-Fi/WAN.
- **gRPC / REST / WebSocket** for service calls and streams.
- **Wireless realities:** Wi-Fi roaming, dead spots, interference, and multi-second dropouts are normal in industrial sites; protocols must assume *unreliable, delayed, reordered, duplicated* messages.

#### 2.3 Reliability Semantics

| Semantics | Meaning | Use |
| --- | --- | --- |
| **At-most-once** | Fire and forget; may be lost | High-rate telemetry |
| **At-least-once** | Retransmit until acknowledged; duplicates possible | Commands (with idempotency) |
| **Exactly-once (effect)** | Achieved via at-least-once plus deduplication/idempotent handlers | Reservations, task assignments |

**Key Points**

- **Idempotency keys and sequence numbers:** Attach a unique message ID or monotonically increasing sequence number so duplicate or reordered commands are recognized and safely ignored.
- **Heartbeats and timeouts** provide liveness detection; a missing heartbeat is *evidence* of failure, never proof (a slow network looks like a dead robot).
- **Time synchronization** (NTP/PTP) matters for time-window reservations and log correlation; protocols should tolerate bounded clock error rather than assume perfect synchrony.
- **Message envelope:** Include sender ID, message type, sequence number, timestamp, protocol version, and, where security is required, a signature or MAC.

```mermaid
flowchart LR
    subgraph Robot_A
        A1[Local State] --> A2[Protocol Engine<br/>state machine]
        A2 --> A3[Message Layer<br/>seq, ack, retry, dedup]
    end
    subgraph Network[Unreliable Network: loss, delay, reorder, duplicate]
        N1[Broker / Multicast / Peer links]
    end
    subgraph Robot_B
        B3[Message Layer<br/>seq, ack, retry, dedup] --> B2[Protocol Engine<br/>state machine]
        B2 --> B1[Local State]
    end
    A3 <--> N1
    N1 <--> B3
```

### 3. Formal Properties: What a Protocol Must Guarantee

Specify protocols by **safety** properties (nothing bad ever happens) and **liveness** properties (something good eventually happens).

| Property | Type | Multi-Robot Example |
| --- | --- | --- |
| **Mutual exclusion** | Safety | At most one robot holds an intersection lock at a time |
| **Agreement** | Safety | All robots that decide on a leader decide on the same one |
| **Validity** | Safety | A decided value was proposed by some participant |
| **Conflict-freedom** | Safety | No two robots are assigned the same task |
| **Deadlock freedom** | Safety/Liveness | No circular wait among robots holding resources |
| **Termination / progress** | Liveness | Every request is eventually granted or denied |
| **Fairness / freedom from starvation** | Liveness | Every waiting robot is eventually served |
| **Bounded response time** | Timing | A grant is issued within $T_{\max}$ under normal conditions |

**Key Points**

- **FLP impossibility:** In a fully asynchronous system, no deterministic protocol can guarantee consensus if even one process may crash. Practical protocols therefore assume *partial synchrony* (timeouts) or use randomization; guarantees hold when the network behaves well enough for long enough.
- **CAP-style trade-off:** During a network partition, a system must choose between consistency (refuse to act on possibly stale shared state) and availability (continue acting locally). For physical robots the safe default is usually **consistency for safety-critical shared resources** (do not enter an uncertain zone) and **availability for local safety** (each robot remains safe and can stop on its own).
- **Safety must not depend on liveness of the network:** A protocol may stall the fleet (a liveness failure) but must not cause collision (a safety failure). Robots that cannot confirm a grant hold still.

### 4. Failure Models and Fault Detection

| Failure | Description | Protocol Response |
| --- | --- | --- |
| **Crash-stop** | Robot/service stops and does not recover | Timeout detection; reassign tasks; conservative resource handling |
| **Crash-recovery** | Restarts with lost/partial state | Rejoin protocol; state reconciliation |
| **Omission / message loss** | Messages dropped | Retransmission with acknowledgments |
| **Network partition** | Subsets cannot communicate | Quorum rules, safe-hold behavior, rejoin merge |
| **Timing (performance) faults** | Slow responses | Adaptive timeouts, lease extension by status |
| **Byzantine / malicious** | Arbitrary or hostile behavior (compromised device, buggy vendor stack) | Authentication, validation, plausibility checks, quorum with $3f+1$ replicas for Byzantine tolerance [Inference: rarely full BFT in AMR fleets; typically security controls plus validation] |

**Failure detectors:** Heartbeat with timeout $T_{\text{fail}}$ set from measured latency statistics; **phi-accrual** style detectors output a suspicion level rather than a binary verdict. An unreliable detector can produce false suspicions, so protocols must tolerate wrongly suspected robots (for example, a "dead" robot that is merely disconnected but still moving).

### 5. Protocols by Coordination Problem

#### 5.1 Mutual Exclusion and Resource Reservation

The foundational protocol for shared space (intersections, doors, elevators, chargers). Variants:

- **Centralized lock server:** A traffic manager grants exclusive access. Simple; single point of coordination (mitigate with replication).
- **Token-based:** A single token circulates; the holder may enter the section. Tokens can be lost with a crashed holder, requiring regeneration logic and uniqueness guarantees.
- **Distributed mutual exclusion (Ricart–Agrawala style):** A robot broadcasts a timestamped request and enters after receiving replies from all peers; costs $2(n-1)$ messages per entry and assumes reliable delivery and no crashes, so it is rarely used unchanged in AMR fleets.
- **Quorum/lease-based:** Access requires a lease from a majority of coordinators; leases expire to recover from crashes.

**Lease-based exclusion with conservative recovery** is the pragmatic choice:

$$\text{Grant}(r, S, t) \Rightarrow \text{holder}(S)=r \ \text{for}\ [t,\ t+\Delta_{\text{lease}}]\ \text{unless renewed}$$

A lease expiry means the *grant is void*, not that the robot has left. The section remains *uncertain* until the robot's exit is confirmed or independently verified.

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Requesting: need section S
    Requesting --> Waiting: denied / queued
    Requesting --> Holding: granted (lease)
    Waiting --> Holding: granted
    Waiting --> Idle: request cancelled
    Holding --> Holding: lease renewed (heartbeat)
    Holding --> Exiting: reached exit point
    Exiting --> Idle: exit confirmed, lock released
    Holding --> Uncertain: lease expired / link lost
    Uncertain --> Idle: exit verified (position report, operator)
    Uncertain --> Holding: heartbeat resumes
```

#### 5.2 Task Allocation Protocols

Protocols that implement the allocation algorithms in a distributed or fault-tolerant way:

**Contract Net Protocol (CNP)** (Smith, 1980), the classic auction-style handshake:

1. **Announce:** The manager broadcasts a task description and bid deadline.
2. **Bid:** Eligible contractors evaluate the task and submit bids (cost/utility, capability, ETA).
3. **Award:** The manager selects the best bid and sends an award; others receive rejections.
4. **Acknowledge/Execute:** The winner confirms and executes, reporting progress/completion (or failure).

```mermaid
sequenceDiagram
    participant M as Manager (auctioneer)
    participant R1 as Robot 1
    participant R2 as Robot 2
    participant R3 as Robot 3
    M->>R1: CallForProposal(task T, deadline)
    M->>R2: CallForProposal(task T, deadline)
    M->>R3: CallForProposal(task T, deadline)
    R1-->>M: Propose(cost=42)
    R2-->>M: Propose(cost=35)
    R3-->>M: Refuse(low battery)
    M->>M: Select best bid (R2)
    M->>R2: AcceptProposal(T)
    M->>R1: RejectProposal(T)
    R2-->>M: Confirm(T)
    R2-->>M: Inform(done) / Failure(reason)
```

**Key Points**

- **Timeouts are essential:** the manager must decide with the bids received by the deadline; award messages need acknowledgment, and an unacknowledged award must be re-issued or re-auctioned.
- **Double-assignment hazard:** If a robot bids on multiple tasks simultaneously and wins several, it may over-commit. Mitigations: bid *reservation* (hold capacity for outstanding bids), sequential auctions, or a commit-then-confirm step.
- **Consensus-Based Bundle Algorithm (CBBA)** is a decentralized protocol in which robots build bundles and exchange *winning-bid* and *winning-agent* vectors with neighbors, applying deterministic conflict-resolution rules until agreement; it converges under connectivity assumptions and provides approximation guarantees for submodular scores [Inference: guarantees depend on assumptions about score structure and network connectivity].
- **Idempotent task assignment message:** `(task_id, robot_id, assignment_version)`; receivers ignore stale versions.

#### 5.3 Leader Election and Role Assignment

Needed when a coordinator role must be filled dynamically (auctioneer, zone controller, formation leader) or when a fleet manager fails over.

| Algorithm | Idea | Notes |
| --- | --- | --- |
| **Bully algorithm** | Highest-ID live node wins; challenges lower/higher IDs | Simple; assumes reliable failure detection |
| **Ring election (Chang–Roberts)** | ID circulates around a logical ring | $O(n)$ to $O(n^2)$ messages |
| **Raft leader election** | Randomized election timeouts, term numbers, majority votes | Strong safety (one leader per term); widely implemented (etcd, Consul) |
| **Lease-based leadership** | Leader holds a time-bounded lease from a consensus store | Requires bounded clock drift |

**Key Points**

- **Fencing tokens:** Each leader term carries a monotonically increasing token attached to every command; robots and infrastructure reject commands with a token older than the latest seen. This defeats a *zombie* former leader (for example, one paused by a network stall) issuing outdated grants — a critical **split-brain** protection.
- **Minimum quorum:** With $n$ replicas, a majority quorum requires $\lfloor n/2 \rfloor + 1$ votes, tolerating $f = \lfloor (n-1)/2 \rfloor$ crash failures.

#### 5.4 Consensus and Shared State Agreement

For state that must be identical across participants (reservation table, map version, zone configuration):

- **Paxos / Raft (crash-fault-tolerant replicated log):** A leader appends commands to a replicated log; entries commit when a majority acknowledges; all replicas apply committed entries in the same order, yielding a consistent replicated state machine.
- **Two-Phase Commit (2PC):** A coordinator asks all participants to *prepare*, then *commit* or *abort*; blocking if the coordinator fails at a bad moment. Used for atomic multi-resource acquisition (for example, reserving a door *and* an elevator together), where all-or-nothing semantics matter.
- **Average consensus (continuous values):** Robots iteratively average with neighbors to agree on a scalar (for example, a shared clock offset or fleet load estimate):

$$x_i(k+1) = x_i(k) + \varepsilon \sum_{j \in \mathcal{N}_i} \big(x_j(k) - x_i(k)\big)$$

For a connected undirected communication graph with step size $0 < \varepsilon < 1/\Delta$ (where $\Delta$ is the maximum node degree), all $x_i$ converge to the average of the initial values. Convergence speed is governed by the algebraic connectivity (second-smallest Laplacian eigenvalue $\lambda_2$) of the graph: poorly connected teams converge slowly.

- **Gossip protocols:** Randomized pairwise exchange; eventually consistent, scalable, and resilient to churn, but without hard timing bounds.
- **CRDTs (Conflict-free Replicated Data Types):** Data structures (counters, sets, registers) with merge functions that converge without coordination; useful for non-critical shared state such as map annotations or observation layers, where eventual consistency suffices. They are *not* appropriate for mutual-exclusion decisions.

**Key Points**

- Choose the **consistency level to match the consequence**: strong consistency (consensus/lock service) for reservations and safety-relevant zones; eventual consistency (gossip/CRDT) for telemetry, heatmaps, and soft map layers.
- **Map versioning and atomic rollout:** Use a two-phase approach: distribute the new map and confirm receipt from all robots (*prepare*), then broadcast an activation time or command (*commit*), so robots never operate on mismatched maps in the same zone.

#### 5.5 Handshake Protocols with Infrastructure

Doors, elevators, conveyors, and stations use request/acknowledge handshakes with explicit states and timeouts:

```mermaid
sequenceDiagram
    participant R as AMR
    participant F as Fleet Service
    participant D as Door Controller
    R->>F: Approaching door D (ETA)
    F->>D: RequestOpen(D, robot_id)
    D-->>F: Opening
    D-->>F: Open (confirmed)
    F-->>R: Release path through D
    R->>R: Traverse (local safety active)
    R->>F: Cleared door D
    F->>D: ReleaseDoor(D)
    D-->>F: Closing / Closed
    Note over F,D: Timeout at each step: reroute, retry, or alert operator
```

**Key Points**

- Each step has a **timeout and a defined fallback** (retry, alternate route, escalate).
- **Interlock separation:** If the door protects people from a hazard, the interlock logic belongs to independent, certified infrastructure and must not depend on the fleet handshake.
- **Conveyor/station handoff:** Use a *ready → request → confirm → transfer → complete* sequence with mutual confirmation to avoid loading onto an absent or moving conveyor.

#### 5.6 Formation, Convoy, and Leader–Follower Protocols

For platooning, convoy driving, or cooperative transport:

- **Leader–follower:** Followers maintain a desired relative pose or headway to the leader using the leader's broadcast state (position, velocity, intent).
- **Virtual structure / behavior-based formation:** The formation is a virtual rigid body; each robot tracks its slot.
- **Consensus-based formation control:** Each robot drives to reduce the error between measured relative positions and desired offsets, using neighbor information:

$$u_i = -\sum_{j \in \mathcal{N}_i} k\,\big[(p_i - p_j) - (\delta_i - \delta_j)\big]$$

where $p_i$ is robot $i$'s position, $\delta_i$ its desired formation offset, and $k$ a gain.

- **String stability (convoys):** For a chain of followers using headway control, disturbances should *attenuate* rather than amplify down the chain. A time-headway policy $d_i^{\text{des}} = d_0 + h\,v_i$ with sufficiently large headway $h$ relative to actuator/communication lag promotes string stability [Inference: exact conditions depend on controller and delay model].
- **Communication dependence:** Include latency in the safe-gap calculation; on message loss beyond a timeout, followers degrade to sensor-only following at increased gap, and stop if the leader is lost.
- **Cooperative payload carrying** additionally requires tight synchronization of speed and heading commands and load-sharing monitoring; typically handled by a dedicated controller layer beneath the allocation/coordination protocol.

#### 5.7 Rendezvous, Synchronization, and Handover

- **Barrier synchronization:** All members of a group reach a checkpoint before any proceeds (for example, coordinated lift start). Implemented via a coordinator collecting *ready* messages, then broadcasting *go* (with timeout and abort path).
- **Rendezvous protocol:** Agree on a meeting point/time (for example, tug hands off a cart to another robot): both propose ETAs, the coordinator fixes a slot, both confirm arrival, then a handover with explicit ownership transfer.
- **Ownership transfer (payload/task):** Use a two-step handoff: *offer → accept → transfer → confirm-release*; at all times exactly one robot is the owner of record. If confirmation is lost, the previous owner must not discard responsibility until a verified state exists.

#### 5.8 Distributed Decision and Information Sharing

- **Shared situational awareness:** Robots publish observations (dynamic obstacles, blocked aisles, human presence). Receivers treat peer data as *advisory*, apply plausibility and freshness checks (timestamp, source reliability), and never let shared data override their own certified safety sensing.
- **Distributed map merging:** Exchange submaps with pose-graph alignment and loop-closure validation; guard against corrupted or misaligned contributions.
- **Belief consensus:** Agreement on estimated quantities (for example, human presence in a zone) through weighted fusion; use covariance intersection when correlations between estimates are unknown, to avoid overconfidence.

#### 5.9 Human and Operator Interaction Protocols

- **Override and takeover:** A well-defined state machine for operator pause, teleoperation, and resume, with explicit authority arbitration (who is in control right now) and safe return-to-autonomy checks (relocalization, clear surroundings).
- **Zone lockout (maintenance):** A person requests exclusive access; the traffic layer drains robots from the zone, confirms empty, then grants the lockout; robots are prevented from re-entering until released. Certified safety interlocks remain the authority for personnel safety.

### 6. Interoperability Protocols and Standards

| Standard / Framework | Scope | Coordination Relevance |
| --- | --- | --- |
| **VDA 5050** | Master control ↔ AGV/AMR communication over MQTT/JSON: orders (node/edge graphs with `released` flags), instant actions, state reporting, factory-sheet, visualization | Horizon-based path release implements reservation grants; `orderUpdateId` provides versioned, idempotent updates |
| **Open-RMF** | Open-source multi-fleet interoperability: shared traffic schedule, fleet adapters, door/lift adapters, task dispatch | Cross-vendor traffic deconfliction and infrastructure handshakes |
| **MassRobotics Interoperability Standard** | Status/telemetry exchange between robots and monitoring/fleet systems | Common data model for heterogeneous fleets |
| **OPC UA (and robotics companion specifications)** | Industrial information modeling and integration | Integration with PLCs/MES |
| **ROS 2 / DDS** | Robot-level middleware, discovery, QoS | Intra-fleet messaging; WAN use needs bridging/security |
| **ISO 22166 series (robot modularity) and related emerging work** | Modular robotics interfaces | [Unverified: applicability and maturity vary; verify current status] |

Standard versions, feature sets, and vendor support evolve; verify current specifications before adoption.

**Example**

A VDA 5050-style order update illustrating versioned, incremental release (fields simplified for illustration; consult the specification for the exact schema):

```json
{
  "orderId": "order-7781",
  "orderUpdateId": 3,
  "nodes": [
    { "nodeId": "N10", "sequenceId": 0, "released": true },
    { "nodeId": "N11", "sequenceId": 2, "released": true },
    { "nodeId": "N12", "sequenceId": 4, "released": false }
  ],
  "edges": [
    { "edgeId": "E10-11", "sequenceId": 1, "released": true,
      "startNodeId": "N10", "endNodeId": "N11" },
    { "edgeId": "E11-12", "sequenceId": 3, "released": false,
      "startNodeId": "N11", "endNodeId": "N12" }
  ]
}
```

**Output**

The robot may drive through N10 → N11 (released) but must stop at N11 because edge E11-12 and node N12 are not released. When the traffic manager grants the next section, it publishes `orderUpdateId: 4` with those elements set to `released: true`. A robot that receives an out-of-order or duplicate update (lower `orderUpdateId`) ignores it, which gives idempotency and protection against reordered messages.

### 7. A Worked Protocol: Reliable Reservation over an Unreliable Link

**Requirements:** Exclusive access to critical section $S$; tolerate lost, duplicated, and reordered messages; never grant $S$ to two robots; recover from robot or manager crash.

**Message set**

| Message | Direction | Fields |
| --- | --- | --- |
| `REQUEST` | Robot → Manager | `robot_id`, `section`, `request_id`, `eta`, `priority` |
| `GRANT` | Manager → Robot | `request_id`, `section`, `lease_expiry`, `term_token` |
| `DENY/QUEUED` | Manager → Robot | `request_id`, `queue_position` |
| `RENEW` | Robot → Manager | `request_id`, `progress` |
| `EXIT` | Robot → Manager | `request_id`, `section`, `exit_position` |
| `RELEASE_ACK` | Manager → Robot | `request_id` |

**Rules**

1. The robot retransmits `REQUEST` with the same `request_id` until it receives a response; the manager treats repeats as duplicates (idempotent).
2. The robot **enters only after receiving a valid `GRANT`** with an unexpired lease and current `term_token`.
3. The robot renews the lease at interval $T_{\text{renew}} < \Delta_{\text{lease}}/2$; if it cannot renew before expiry, it **stops at the next safe point** (it must not enter *further* into the section on an expired lease).
4. On `EXIT`, the manager marks the section free only after verifying that the reported exit position is outside the section footprint (and, where available, corroborated by other sensing).
5. On lease expiry without `EXIT`, the manager sets state `UNCERTAIN` and refuses grants until resolved.
6. After manager failover, the new leader (higher `term_token`) reconstructs section states from robot reports and treats unreported sections as `UNCERTAIN`.

**Example**

A robot-side protocol engine, with retransmission, deduplication, and the "no motion on expired lease" rule (simplified; transport and persistence omitted):

```python
import time, uuid
from enum import Enum, auto

class RS(Enum):
    IDLE = auto(); REQUESTING = auto(); HOLDING = auto(); STOPPED_NO_LEASE = auto()

class ReservationClient:
    def __init__(self, robot_id, send, retry_s=0.5, renew_s=1.0):
        self.robot_id, self.send = robot_id, send
        self.retry_s, self.renew_s = retry_s, renew_s
        self.state, self.req_id = RS.IDLE, None
        self.lease_expiry, self.token = 0.0, -1
        self._last_tx = 0.0

    def request(self, section, eta):
        self.req_id = str(uuid.uuid4())     # idempotency key
        self.section, self.eta = section, eta
        self.state = RS.REQUESTING
        self._tx_request()

    def _tx_request(self):
        self._last_tx = time.monotonic()
        self.send({"type": "REQUEST", "robot_id": self.robot_id,
                   "section": self.section, "request_id": self.req_id,
                   "eta": self.eta})

    def on_message(self, m):
        if m.get("request_id") != self.req_id:
            return                            # stale or foreign message: ignore
        if m["type"] == "GRANT" and m["term_token"] >= self.token:
            self.token = m["term_token"]      # fencing: reject older leaders
            self.lease_expiry = m["lease_expiry"]
            self.state = RS.HOLDING

    def tick(self, now=None):
        now = time.monotonic() if now is None else now
        if self.state == RS.REQUESTING and now - self._last_tx > self.retry_s:
            self._tx_request()                # retransmit until answered
        if self.state == RS.HOLDING:
            if now >= self.lease_expiry:
                self.state = RS.STOPPED_NO_LEASE   # must halt at next safe point
            elif now - self._last_tx > self.renew_s:
                self._last_tx = now
                self.send({"type": "RENEW", "robot_id": self.robot_id,
                           "request_id": self.req_id})

    def may_advance_into_section(self, now=None):
        now = time.monotonic() if now is None else now
        return self.state == RS.HOLDING and now < self.lease_expiry
```

**Output**

While the manager is unreachable, the robot keeps retransmitting the same `request_id` and remains outside the section. After a valid `GRANT`, `may_advance_into_section()` returns `True` until the lease expires; if renewals fail, the state becomes `STOPPED_NO_LEASE` and the navigation layer must halt at the next safe point (it does not assume the section is free for others, which the manager handles conservatively as `UNCERTAIN`). The `term_token` comparison rejects grants from a stale (pre-failover) manager.

### 8. Timing Analysis

Protocols consume time that must be budgeted against physical motion.

**Reservation latency budget**

$$T_{\text{grant}} = T_{\text{tx}} + T_{\text{queue}} + T_{\text{decide}} + T_{\text{rx}} + T_{\text{retx}}$$

A robot moving at speed $v$ needs released path at least

$$L_{\text{release}} \ge v\,\big(T_{\text{grant,worst}} + T_{\text{plan}}\big) + d_{\text{stop}}(v)$$

ahead of it so it does not exhaust released path (and must stop) while waiting for the next grant. If $L_{\text{release}}$ is larger than desirable, reduce $v$ near critical sections or shorten worst-case latency (wired backhaul, edge-hosted manager, better Wi-Fi roaming).

**Example**

$v = 1.2\ \text{m/s}$, worst-case grant round trip $T_{\text{grant,worst}} = 0.6\ \text{s}$, planning $T_{\text{plan}} = 0.1\ \text{s}$, stopping distance $d_{\text{stop}} = 0.9\ \text{m}$:

$$L_{\text{release}} \ge 1.2 \times (0.6 + 0.1) + 0.9 = 0.84 + 0.9 = 1.74\ \text{m}$$

**Output**

The manager should release at least about **1.74 m** of path ahead of the robot to avoid stop-and-go behavior under worst-case latency. If the site's Wi-Fi occasionally exceeds 0.6 s, the robot will stop rather than proceed into unreleased space, which is the intended fail-safe behavior.

**Lease and timeout tuning**

- Lease $\Delta_{\text{lease}}$ must exceed the longest expected section traversal (including safety-scanner-induced pauses); otherwise nuisance expiries create `UNCERTAIN` states. Extend leases when the robot reports "stopped by safety function" rather than treating it as failure.
- Failure-detection timeout $T_{\text{fail}}$ trades detection speed against false suspicion: choose from measured latency percentiles (for example, several times the 99th percentile) and adapt.

### 9. Scalability Considerations

| Concern | Technique |
| --- | --- |
| **Message volume grows with fleet size** | Hierarchical/zoned coordinators; rate-limited telemetry; delta compression; local scoping (only neighbors receive fine-grained state) |
| **Consensus latency** | Keep consensus groups small (3–5 replicas) and coordinate at coarse granularity; avoid consensus on every high-rate control message |
| **Discovery storms (DDS, multicast) on Wi-Fi** | Unicast discovery/discovery servers, filtered topics, gateways |
| **Reservation hotspots** | Partition by zone; hierarchical locking; admission control at the congestion knee |
| **Combinatorial coordination (auctions, coalition formation)** | Restrict bidders by proximity/capability; bound bundle sizes; batch windows |
| **Multi-site** | Site-local coordination with cloud-level orchestration; tolerate WAN loss |

Message complexity of common patterns (with $n$ robots): centralized request/grant $O(1)$ per event; broadcast auction $O(n)$ per task; all-to-all mutual exclusion $O(n)$ per entry (Ricart–Agrawala $2(n-1)$); gossip $O(\log n)$ rounds to spread information.

### 10. Security and Trust in Coordination

Coordination messages can command physical motion, so they are safety-relevant assets.

- **Authentication and authorization:** Mutual TLS or equivalent between robots, managers, and gateways; role-based permissions (a robot may request its own reservations but not override another robot's).
- **Message integrity and anti-replay:** Signatures/MACs plus sequence numbers or nonces; reject stale or replayed commands.
- **Validation of peer claims:** Treat data from other robots as untrusted input: range and plausibility checks, freshness limits, and cross-checks against own sensing.
- **Segmentation and least privilege:** Separate safety, robot, and enterprise networks; restrict management interfaces.
- **Secure updates and configuration:** Signed firmware and parameter sets; audit logs for configuration changes and operator commands.
- **Resilience to denial of service:** Rate limits per sender, bounded queues, and defined safe behavior on message flood (robots continue safe local operation).
- **Standards context:** IEC 62443 for industrial control system security; security failures can have safety consequences, so security and safety analyses should be coordinated.

### 11. Testing and Verification

| Activity | Purpose |
| --- | --- |
| **Protocol specification with state machines and sequence diagrams** | Unambiguous behavior, review |
| **Model checking (TLA+, Promela/SPIN, UPPAAL for timed systems)** | Verify mutual exclusion, absence of deadlock, and timing properties under message loss/reordering/crash [Inference: state-space limits require abstraction] |
| **Property-based and randomized testing** | Explore message interleavings, duplicates, and delays |
| **Fault injection (network partition, message drop/duplicate/delay, manager crash, robot freeze)** | Confirm safe behavior and recovery |
| **Simulation at scale** | Load, congestion, and performance limits |
| **Deterministic replay of logged traces** | Reproduce field incidents |
| **Interoperability conformance tests** | Verify adherence to VDA 5050/Open-RMF interfaces across vendors |
| **Staged field trials** | Real wireless behavior, roaming, interference |

**Key invariants to assert continuously in code and monitors**

- No two robots hold exclusive grants for overlapping resources at the same time.
- Every robot inside a critical section holds a valid (or uncertain-tracked) grant.
- The fencing token on commands is non-decreasing at each receiver.
- A task has at most one active owner (or an explicit multi-robot coalition).

### 12. Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Assuming reliable, ordered delivery | Duplicate/lost grants, double assignment | Idempotent messages, sequence numbers, retransmission |
| Treating timeout as proof of failure | Two robots in one section; task duplication | Conservative *uncertain* state; verification before reuse |
| No fencing on leader changes | Split-brain grants from a stale leader | Term/fencing tokens checked by receivers |
| Auction winner over-commits | Missed deadlines, battery violations | Bid reservation, sequential award, feasibility recheck at award |
| Consensus for high-rate data | Latency and load explosion | Use eventual consistency for non-critical state |
| Strong consistency required but eventual used (or vice versa) | Safety hazards or needless stalls | Match consistency level to consequence |
| Unbounded retry storms | Network collapse after an outage | Exponential backoff with jitter; rate limits |
| Long leases without heartbeats | Stuck resources after crashes | Short leases with renewal |
| Reordered map/config updates | Robots on inconsistent maps | Versioned two-phase rollout |
| Trusting peer data blindly | Corrupted or malicious influence | Authentication, plausibility checks, keep own certified sensing authoritative |
| Coordination logic in the safety path | Safety depends on network/software | Keep certified safety independent of coordination protocols |
| Clock assumptions without tolerance | Wrong time-window decisions | Bounded-skew design, monotonic clocks locally, sync monitoring |
| Ignoring rejoin/recovery flows | Robots that reboot cause conflicts | Rejoin protocol with state reconciliation before acting |
| Vendor-specific extensions without adapters | Integration lock-in | Standard interfaces plus adapter layer |

### 13. Design Checklist

1. Enumerate coordination problems (exclusion, allocation, agreement, handshakes, formation, handover) and their consequence levels (safety-relevant vs. performance-only).
2. Choose the control locus and communication substrate per problem; specify QoS, discovery, and network assumptions.
3. Define the failure model (crash, omission, partition, Byzantine/security) and the desired behavior in each case.
4. Specify each protocol as a state machine with message formats, versions, idempotency keys, timeouts, and retry policy.
5. State safety and liveness properties and identify which are guaranteed always vs. under good-network conditions.
6. Use leases, fencing tokens, and conservative *uncertain* handling for any exclusive resource.
7. Select consensus/replication only where strong consistency is needed; use gossip/CRDTs for soft state.
8. Budget time: grant latency, release horizon, lease lengths, failure-detection timeouts; validate with measured network statistics.
9. Define behavior on link loss and manager failover for both robots and services (safe hold, rejoin, reconciliation).
10. Adopt standard interfaces (VDA 5050, Open-RMF, MassRobotics) where multi-vendor operation is expected; isolate vendor specifics in adapters.
11. Add authentication, integrity, anti-replay, and validation of peer data; segment networks.
12. Verify with model checking where feasible, fault-injection testing, large-scale simulation, and staged field trials; monitor invariants in production.

**Conclusion**

Multi-robot coordination protocols are the contracts that let independent AMRs behave as a coherent team: they specify who may act, when, on what shared information, and what happens when messages are lost, participants fail, or leaders change. Sound designs separate safety from liveness (the fleet may stall, but must not collide), use leases with conservative handling of uncertain occupancy, protect against split-brain with fencing tokens and quorum-based leadership, choose the consistency model to match the consequence of an error, and budget protocol latency explicitly against robot speed and stopping distance. Established building blocks (lock/lease reservation, Contract Net and CBBA auctions, Raft-style consensus, two-phase handshakes, gossip and consensus averaging, horizon-based path release as in VDA 5050) are combined per problem rather than forced into a single mechanism. Guarantees depend on the assumed failure and timing model, network quality, and correct implementation, so validate protocols through formal analysis where practical, fault injection, simulation, and field trials, and keep certified safety functions independent of coordination software.

**Next Steps**

- Implement the lease-based reservation protocol (client and manager) with fencing tokens and test it under injected loss, duplication, reordering, and manager failover
- Model the reservation and leader-failover protocol in TLA+ or Promela and check mutual exclusion and deadlock freedom
- Build a Contract Net and a CBBA prototype and compare convergence, message counts, and solution quality under degraded connectivity
- Measure real Wi-Fi/5G latency distributions on a target site and derive lease, timeout, and release-horizon parameters
- Implement a two-phase map/configuration rollout with rollback and verify no mixed-version operation
- Prototype a VDA 5050 master/robot pair (or an Open-RMF fleet adapter) and exercise order updates with `released` flags and versioning
- Design a convoy/leader–follower controller with communication-loss degradation and evaluate string stability in simulation
- Draft a threat model for coordination messages (spoofing, replay, flooding) and add authentication and rate limiting

**Related Topics**

- Fleet management architectures
- Task allocation algorithms
- Traffic management and deadlock avoidance
- Consensus and replication (Raft, Paxos) for high-availability control services
- Distributed systems fundamentals (FLP, CAP, failure detectors, logical clocks)
- Contract Net Protocol and market-based coordination (CBBA)
- Formation control and cooperative transport
- Interoperability standards (VDA 5050, Open-RMF, MassRobotics)
- Cybersecurity for industrial robot fleets (IEC 62443)
- Formal verification of coordination protocols (TLA+, UPPAAL)
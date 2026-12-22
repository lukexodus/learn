## Multi Robot Cell Coordination


### Scope and Definitions

**Multi-robot cell coordination** is the set of methods, software architectures, and safety mechanisms that let two or more robots (and their peripherals: positioners, conveyors, fixtures, feeders) work in the same cell without collisions, deadlocks, or wasted cycle time, while producing a correct process outcome.

Coordination problems fall into three layers:

| Layer | Question answered | Typical mechanism |
| --- | --- | --- |
| Task coordination | Who does which operation, and in what order? | Task allocation, scheduling, workflow/state machines |
| Space and resource coordination | Who may occupy which volume or use which tool/fixture, and when? | Interference zones, mutexes, reservation, collision checking |
| Motion/time coordination | How do trajectories align in time (or in a shared frame)? | Synchronized clocks, master-slave, coordinated motion, time-parameterized paths |

**Key Points**

- Coordination can be **loosely coupled** (robots share only zones and handshakes) or **tightly coupled** (robots hold one workpiece together or follow a common trajectory with fixed relative pose).
- Safety functions (zone limiting, stops) must remain independent of coordination logic. Coordination software requests; certified safety hardware enforces.
- The architecture choice (centralized, hierarchical, decentralized) is driven by coupling, determinism requirements, and failure behavior.

### Coupling Taxonomy

| Class | Description | Example | Dominant difficulty |
| --- | --- | --- | --- |
| Independent | Disjoint workspaces, no shared resources | Two robots on separate stations | Minimal; only shared infrastructure |
| Shared-resource | Disjoint tasks, overlapping volumes or shared tools | Two welders reaching one fixture from opposite sides | Mutual exclusion, deadlock avoidance |
| Sequential handoff | Output of one robot is input to another | Pick from conveyor, hand to assembly robot | Synchronization, buffering, handshake reliability |
| Coordinated motion | Relative pose between end-effectors constrained in real time | Dual-arm carry of a long panel | Closed kinematic chain, tight clock sync |
| Cooperative manipulation | Shared load with internal-force management | Two robots lifting one heavy part | Force/impedance control, stiffness |

### Architecture Patterns

```mermaid
flowchart TD
    subgraph CENTRAL[Centralized]
        C1[Cell Controller / PLC] --> R1a[Robot 1]
        C1 --> R2a[Robot 2]
        C1 --> R3a[Robot 3]
    end
    subgraph HIER[Hierarchical]
        H0[Cell Supervisor] --> H1[Zone Controller A]
        H0 --> H2[Zone Controller B]
        H1 --> HR1[Robot 1]
        H1 --> HR2[Robot 2]
        H2 --> HR3[Robot 3]
    end
    subgraph DECENT[Decentralized]
        D1[Robot 1 agent] <--> D2[Robot 2 agent]
        D2 <--> D3[Robot 3 agent]
        D1 <--> D3
    end
```

| Pattern | Strengths | Weaknesses | Typical fit |
| --- | --- | --- | --- |
| Centralized (PLC or cell controller owns the sequence) | Global view, deterministic, simple to reason about and test | Single point of failure, scaling limits, robot-vendor-agnostic code needed | Most industrial cells (2 to 6 robots) |
| Hierarchical | Scales, isolates failure domains, matches cell/zone layout | Interface complexity between layers | Large lines, multi-cell stations |
| Decentralized (peer-to-peer, negotiation) | Resilient, flexible, reconfigurable | Harder to guarantee determinism/liveness; harder to certify | Research cells, mobile manipulators, flexible manufacturing |
| Master-slave (one robot's controller drives another) | Tight coordination natively supported by vendors | Vendor lock-in, master failure stops everything | Welding with positioners, dual-arm |

**Key Points**

- Industrial practice favors a **PLC or cell supervisor as the orchestrator** with robots as intelligent actuators exposing a small command/status interface.
- Choose centralized for determinism and traceability, then partition hierarchically when the cell grows.

### System Architecture Diagram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 740 430" width="740" height="430" font-family="sans-serif" font-size="13">
<title>Multi Robot Cell Coordination Architecture (svg_diagram)</title>
<text x="370" y="22" text-anchor="middle" font-weight="bold" font-size="15">Multi Robot Cell Coordination Architecture (svg_diagram)</text>
<rect x="30" y="38" width="680" height="62" rx="8" fill="#e8f1fb" stroke="#2b6cb0" />
<text x="370" y="62" text-anchor="middle" font-weight="bold">Cell Supervisor (PLC / orchestration service)</text>
<text x="370" y="84" text-anchor="middle">Scheduler · Zone/resource manager · Recipe/job manager · Fault handler</text>
<rect x="30" y="125" width="320" height="70" rx="8" fill="#f0f7ee" stroke="#2f855a" />
<text x="190" y="148" text-anchor="middle" font-weight="bold">Planning and Verification</text>
<text x="190" y="170" text-anchor="middle">Task allocation · Offline sim · Collision checks</text>
<rect x="390" y="125" width="320" height="70" rx="8" fill="#f0f7ee" stroke="#2f855a" />
<text x="550" y="148" text-anchor="middle" font-weight="bold">Time and Messaging</text>
<text x="550" y="170" text-anchor="middle">PTP / fieldbus clock · Handshake signals · Event log</text>
<rect x="30" y="225" width="150" height="80" rx="8" fill="#fff5e6" stroke="#c05621" />
<text x="105" y="250" text-anchor="middle" font-weight="bold">Robot A</text>
<text x="105" y="272" text-anchor="middle">Controller</text>
<text x="105" y="290" text-anchor="middle">Zone 1 / Zone S</text>
<rect x="210" y="225" width="150" height="80" rx="8" fill="#fff5e6" stroke="#c05621" />
<text x="285" y="250" text-anchor="middle" font-weight="bold">Robot B</text>
<text x="285" y="272" text-anchor="middle">Controller</text>
<text x="285" y="290" text-anchor="middle">Zone 2 / Zone S</text>
<rect x="390" y="225" width="150" height="80" rx="8" fill="#fff5e6" stroke="#c05621" />
<text x="465" y="250" text-anchor="middle" font-weight="bold">Positioner</text>
<text x="465" y="272" text-anchor="middle">External axis</text>
<text x="465" y="290" text-anchor="middle">Fixture</text>
<rect x="570" y="225" width="140" height="80" rx="8" fill="#fff5e6" stroke="#c05621" />
<text x="640" y="250" text-anchor="middle" font-weight="bold">Conveyor / Feeder</text>
<text x="640" y="272" text-anchor="middle">Part presence</text>
<text x="640" y="290" text-anchor="middle">Vision trigger</text>
<rect x="30" y="335" width="680" height="80" rx="8" fill="#fde8e8" stroke="#c53030" stroke-width="2" />
<text x="370" y="360" text-anchor="middle" font-weight="bold">Safety Layer (certified, independent)</text>
<text x="370" y="382" text-anchor="middle">Safety PLC · Per-robot axis/zone limiting · Area scanners · E-stop chain</text>
<text x="370" y="400" text-anchor="middle">Shared zone interlocks (hard-wired or safety-rated fieldbus)</text>
<line x1="190" y1="100" x2="190" y2="125" stroke="#333" marker-end="url(#a)" />
<line x1="550" y1="100" x2="550" y2="125" stroke="#333" marker-end="url(#a)" />
<line x1="120" y1="100" x2="105" y2="225" stroke="#333" marker-end="url(#a)" />
<line x1="300" y1="100" x2="285" y2="225" stroke="#333" marker-end="url(#a)" />
<line x1="440" y1="100" x2="465" y2="225" stroke="#333" marker-end="url(#a)" />
<line x1="620" y1="100" x2="640" y2="225" stroke="#333" marker-end="url(#a)" />
<line x1="370" y1="335" x2="370" y2="305" stroke="#c53030" stroke-width="2" marker-end="url(#a)" />
</svg>

### Task Allocation and Scheduling

#### Problem Formulation

Given a set of operations $J = \{j_1, \dots, j_n\}$ and robots $R = \{r_1, \dots, r_m\}$, assign operations to robots and order them to minimize the makespan $C_{max}$ subject to precedence, reachability, tool capability, and shared-resource constraints. A standard mixed-integer formulation uses binary assignment variables $x_{ir}$:

$$\min \; C_{max} \quad \text{s.t.} \quad \sum_{r \in R} x_{ir} = 1 \;\; \forall i, \qquad C_{max} \ge s_i + p_{ir}\,x_{ir}\;\; \forall i,r$$

where $s_i$ is the start time of operation $i$ and $p_{ir}$ its processing time on robot $r$ (set $x_{ir}=0$ where robot $r$ cannot reach or perform operation $i$). Precedence and non-overlap (disjunctive) constraints are added on top. The general problem is NP-hard, so industrial tools typically use heuristics, constraint programming, or MILP on small instances.

#### Practical Approaches

| Approach | When it works well |
| --- | --- |
| Static assignment from offline planning | Repetitive cell, stable product mix |
| Priority rules / dispatching (e.g., nearest-ready, longest-processing-time) | Dynamic arrivals, simple cells |
| Constraint programming / MILP (e.g., OR-Tools CP-SAT) | Moderate size, hard constraints, need for optimality bounds |
| Auction / contract-net protocols | Decentralized fleets, mobile manipulators |
| Behavior trees / HTN planners | Task decomposition with reactive recovery |

**Example**

Cell scheduling with OR-Tools CP-SAT: each task may run on a subset of robots, robots process one task at a time, and one shared fixture serves one robot at a time.

```python
# schedule_cell.py  (requires: pip install ortools)
from ortools.sat.python import cp_model

# task: (duration_s, allowed_robots, uses_shared_fixture)
TASKS = {
    "pick_A":   (4, ["R1", "R2"], False),
    "pick_B":   (4, ["R1", "R2"], False),
    "weld_1":   (9, ["R1"],       True),
    "weld_2":   (7, ["R2"],       True),
    "inspect":  (5, ["R2"],       False),
}
PRECEDENCE = [("pick_A", "weld_1"), ("pick_B", "weld_2"), ("weld_2", "inspect")]
ROBOTS = ["R1", "R2"]
HORIZON = sum(d for d, _, _ in TASKS.values())

m = cp_model.CpModel()
start, end, opt_intervals = {}, {}, {r: [] for r in ROBOTS}
fixture_intervals = []
assign = {}

for t, (dur, allowed, fixture) in TASKS.items():
    start[t] = m.NewIntVar(0, HORIZON, f"s_{t}")
    end[t] = m.NewIntVar(0, HORIZON, f"e_{t}")
    m.Add(end[t] == start[t] + dur)
    lits = []
    for r in allowed:
        lit = m.NewBoolVar(f"x_{t}_{r}")
        assign[(t, r)] = lit
        iv = m.NewOptionalIntervalVar(start[t], dur, end[t], lit, f"iv_{t}_{r}")
        opt_intervals[r].append(iv)
        lits.append(lit)
    m.AddExactlyOne(lits)
    if fixture:
        fixture_intervals.append(m.NewIntervalVar(start[t], dur, end[t], f"fx_{t}"))

for r in ROBOTS:
    m.AddNoOverlap(opt_intervals[r])          # one task at a time per robot
m.AddNoOverlap(fixture_intervals)             # shared fixture: mutual exclusion
for a, b in PRECEDENCE:
    m.Add(start[b] >= end[a])

makespan = m.NewIntVar(0, HORIZON, "makespan")
m.AddMaxEquality(makespan, list(end.values()))
m.Minimize(makespan)

solver = cp_model.CpSolver()
solver.parameters.max_time_in_seconds = 5
status = solver.Solve(m)
if status in (cp_model.OPTIMAL, cp_model.FEASIBLE):
    print("makespan:", solver.Value(makespan))
    for t in TASKS:
        r = next(r for r in TASKS[t][1] if solver.Value(assign[(t, r)]))
        print(f"{t:8s} {r}  [{solver.Value(start[t])}, {solver.Value(end[t])}]")
```

**Output**

The solver prints the minimal makespan it finds and a start/end interval per task with the assigned robot. The exact assignment may differ between runs when several optimal schedules exist.

**Key Points**

- Treat solver output as a *plan*. At runtime, durations vary, so the supervisor must re-evaluate when actual times diverge, or the cell must be designed with buffers.
- Always include travel and tool-change times in $p_{ir}$ where they are significant.

### Shared Workspace and Interference Management

#### Interference Zones

An **interference zone** is a volume that two or more robots can both enter. Coordination ensures at most one robot occupies it at a time (or that occupancy is compatible, e.g., read-only observation).

Three layers implement this, and they should be combined:

1. **Logical layer (application):** request/grant protocol before entering the zone.
2. **Controller layer (robot):** per-robot axis or Cartesian zone monitoring that stops or limits motion if the robot leaves its permitted area.
3. **Safety layer (certified):** safety-rated zone interlocks that enforce that robot A's "inside zone S" signal and robot B's permission are mutually exclusive.

#### Handshake Protocol

```mermaid
sequenceDiagram
    participant A as Robot A
    participant Z as Zone Manager (PLC)
    participant B as Robot B
    A->>Z: REQUEST(zone S)
    Z-->>A: GRANT(zone S)
    Note over Z,B: Zone S locked, B requests are queued
    A->>A: Move through zone S
    A->>Z: RELEASE(zone S)
    Z-->>B: GRANT(zone S)
    B->>B: Move through zone S
    B->>Z: RELEASE(zone S)
```

Required protocol properties:

- **Mutual exclusion:** never grant a zone to two robots.
- **Bounded waiting / fairness:** queue requests in order or by priority with aging so no robot starves.
- **Liveness under faults:** a lease/timeout releases a zone held by a faulted robot only after the safety layer confirms the robot is stopped and outside, or after operator recovery.
- **Idempotent messages:** repeated REQUEST or RELEASE messages must not corrupt state.

**Example**

A zone manager with FIFO queues and lease tracking. This is application-level logic. The actual protective interlock belongs in the safety PLC.

```python
# zone_manager.py
import threading
import time
from collections import deque


class ZoneManager:
    def __init__(self, zones, lease_s=30.0):
        self._lock = threading.Lock()
        self._owner = {z: None for z in zones}
        self._queue = {z: deque() for z in zones}
        self._granted_at = {}
        self.lease_s = lease_s

    def request(self, robot, zone):
        """Return True if `robot` currently holds `zone`; otherwise enqueue it."""
        with self._lock:
            if self._owner[zone] == robot:
                return True                                   # idempotent
            if self._owner[zone] is None and not self._queue[zone]:
                self._grant(robot, zone)
                return True
            if robot not in self._queue[zone]:
                self._queue[zone].append(robot)
            self._promote(zone)
            return self._owner[zone] == robot

    def release(self, robot, zone):
        with self._lock:
            if self._owner[zone] == robot:
                self._owner[zone] = None
                self._granted_at.pop((zone, robot), None)
                self._promote(zone)

    def expired(self):
        """Zones whose lease expired. Caller must NOT auto-release; it should
        confirm via the safety layer / operator that the robot is clear."""
        now = time.monotonic()
        with self._lock:
            return [(z, r) for z, r in self._owner.items()
                    if r and now - self._granted_at[(z, r)] > self.lease_s]

    def _grant(self, robot, zone):
        self._owner[zone] = robot
        self._granted_at[(zone, robot)] = time.monotonic()

    def _promote(self, zone):
        if self._owner[zone] is None and self._queue[zone]:
            self._grant(self._queue[zone].popleft(), zone)
```

**Key Points**

- A lease expiring does not prove the robot has left the zone. Releasing on timeout alone can cause a collision, so require independent confirmation.
- Keep zone granularity coarse enough to be simple but fine enough to avoid serializing the whole cell. Splitting one large zone into sub-zones often recovers significant throughput.

### Deadlock and Livelock Avoidance

Deadlock occurs when robots each hold a resource the other needs. The four Coffman conditions (mutual exclusion, hold-and-wait, no preemption, circular wait) must all hold; breaking any one prevents deadlock.

| Strategy | Mechanism |
| --- | --- |
| Ordered acquisition | Define a global order on zones/tools; every robot acquires in ascending order (breaks circular wait) |
| All-or-nothing acquisition | Request every needed zone atomically (breaks hold-and-wait) |
| Timeout and retreat | If a second zone is not granted within a bound, retreat to a safe pose and release held zones |
| Wait-for graph detection | Supervisor builds a graph of "robot waits for robot"; a cycle triggers a defined resolution |
| Static path planning | Pre-verify offline that no cyclic dependency can occur |

**Example**

Detect a cycle in the wait-for graph.

```python
# deadlock.py
def find_cycle(wait_for):
    """wait_for: dict robot -> set of robots it is waiting on. Returns a cycle list or None."""
    WHITE, GRAY, BLACK = 0, 1, 2
    color = {r: WHITE for r in wait_for}
    stack = []

    def dfs(u):
        color[u] = GRAY
        stack.append(u)
        for v in wait_for.get(u, ()):
            if color.get(v, WHITE) == GRAY:
                return stack[stack.index(v):] + [v]
            if color.get(v, WHITE) == WHITE:
                cyc = dfs(v)
                if cyc:
                    return cyc
        stack.pop()
        color[u] = BLACK
        return None

    for r in list(wait_for):
        if color[r] == WHITE:
            cyc = dfs(r)
            if cyc:
                return cyc
    return None


print(find_cycle({"R1": {"R2"}, "R2": {"R1"}, "R3": set()}))
```

**Output**

```plaintext
['R1', 'R2', 'R1']
```

**Key Points**

- Livelock (robots repeatedly retreat and retry in lockstep) is avoided with randomized or priority-based back-off, and with a bounded number of retries before escalation to an operator.
- Prefer prevention (ordered acquisition, offline verification) over runtime detection in production cells.

### Multi-Robot Motion Planning and Collision Avoidance

#### Approaches

| Approach | Description | Trade-off |
| --- | --- | --- |
| Zone-based (coarse) | Robots avoid shared volumes via locking | Simple, deterministic, may reduce throughput |
| Prioritized planning | Plan robots sequentially; later robots treat earlier trajectories as time-varying obstacles | Fast, incomplete (can fail to find a solution when one exists) |
| Centralized planning in the composite configuration space | Plan one path for the combined joint vector of all robots | Complete in principle; cost grows rapidly with the number of joints |
| Decoupled with time-scaling (path coordination) | Fix each robot's geometric path; search over timing to avoid collisions | Practical for repetitive industrial paths |
| Reactive avoidance (velocity obstacles, potential fields, MPC) | Online adjustment from sensed states | Responsive; weaker guarantees, needs tuned safety margins |

#### Coordination Diagram (Path Coordination)

For two robots with fixed paths parameterized by $s_1, s_2 \in [0,1]$, the **coordination space** is the unit square. Some region $\mathcal{C}_{obs} \subset [0,1]^2$ corresponds to collision. A valid coordination is a monotone curve from $(0,0)$ to $(1,1)$ avoiding $\mathcal{C}_{obs}$, and its slope encodes relative speed (robot 2 waits where the curve is horizontal, robot 1 waits where it is vertical).

The cell makespan relates to the curve length weighted by each robot's maximum path speed:

$$T = \max\left( \int \frac{ds_1}{\dot{s}_{1,max}},\; \int \frac{ds_2}{\dot{s}_{2,max}} \right) + T_{wait}$$

where $T_{wait}$ is the total time one robot spends delayed by the other.

**Example**

Grid-based search for a collision-free monotone coordination curve, given a function that reports whether the pair $(s_1, s_2)$ is in collision (supplied by a collision checker over the two fixed paths).

```python
# coordination.py
import heapq


def coordinate(collides, n=100, w1=1.0, w2=1.0):
    """
    Find a monotone path through an (n+1)x(n+1) coordination grid.
    collides(i, j) -> bool, for path indices i (robot 1) and j (robot 2).
    Moves: advance 1, advance 2, or advance both. Cost = elapsed time with equal
    per-step speed; waiting (advancing only one robot) costs the same as moving.
    Returns a list of (i, j) steps, or None if no coordination exists.
    """
    start, goal = (0, 0), (n, n)
    if collides(*start) or collides(*goal):
        return None
    pq = [(0.0, start)]
    best = {start: 0.0}
    parent = {}
    while pq:
        cost, (i, j) = heapq.heappop(pq)
        if (i, j) == goal:
            path, cur = [goal], goal
            while cur in parent:
                cur = parent[cur]
                path.append(cur)
            return path[::-1]
        if cost > best[(i, j)]:
            continue
        for di, dj in ((1, 0), (0, 1), (1, 1)):
            ni, nj = i + di, j + dj
            if ni > n or nj > n or collides(ni, nj):
                continue
            step = max(di * w1, dj * w2)            # parallel moves take max, single moves their own
            nc = cost + step
            if nc < best.get((ni, nj), float("inf")):
                best[(ni, nj)] = nc
                parent[(ni, nj)] = (i, j)
                heapq.heappush(pq, (nc, (ni, nj)))
    return None


if __name__ == "__main__":
    # Toy obstacle: both robots in the middle of their paths at once collides.
    obs = lambda i, j: 40 <= i <= 60 and 40 <= j <= 60
    path = coordinate(obs, n=100)
    print(len(path), path[:3], path[-3:])
```

**Key Points**

- Diagonal moves allow both robots to proceed simultaneously, and axis-aligned moves represent one robot waiting. Planned timing must then be executed with margin for tracking error.
- The collision predicate should use inflated geometry (tool, workpiece, cabling) and account for worst-case position error.
- Any offline-coordinated schedule assumes repeatable execution. Add runtime interlocks as a backstop in case execution deviates.

### Synchronization and Timing

#### Clock Synchronization

Tightly coupled applications need a common time base across controllers. Common mechanisms:

| Mechanism | Typical use | Notes |
| --- | --- | --- |
| IEEE 1588 PTP (Precision Time Protocol) | Ethernet-based cells, distributed controllers | Sub-microsecond to microsecond-class sync is achievable with hardware timestamping, depending on network hardware and topology |
| EtherCAT distributed clocks | EtherCAT drives and robot controllers | Sub-microsecond jitter across nodes is typical |
| PROFINET IRT / TSN | Deterministic real-time Ethernet | Scheduled communication cycles |
| Vendor master-slave bus | Same-vendor multi-robot | Often the only supported route for tight coordinated motion |

Achieved accuracy depends on hardware, network load, and configuration, so measure it on the actual cell [Unverified for any specific deployment].

#### Latency Budget

Handshake timing must be budgeted. For a handoff via PLC signals:

$$T_{handshake} = T_{scan,PLC} + T_{bus} + T_{ctrl,poll} + T_{decision}$$

If any term can reach tens of milliseconds, a robot moving at speed $v$ travels $v\,T_{handshake}$ before reacting, which feeds directly into approach-speed limits and zone buffer sizes.

### Coordinated Motion and Cooperative Manipulation

#### Kinematics of a Closed Chain

When two robots hold one rigid object, the relative pose between the end-effectors is constrained. With object pose $\mathbf{T}_O$ and fixed grasp offsets $\mathbf{G}_1, \mathbf{G}_2$, each robot's tool pose is

$$\mathbf{T}_{E_i} = \mathbf{T}_O\,\mathbf{G}_i, \qquad i \in \{1,2\}$$

so commanding the **object** trajectory $\mathbf{T}_O(t)$ determines both robot targets through inverse kinematics.

#### Internal Forces

The wrench applied to the object is the sum of end-effector wrenches mapped through the grasp matrix. Components that do not contribute to object motion are **internal forces** and must be kept small and bounded. With grasp matrix $\mathbf{W} = [\mathbf{W}_1\;\mathbf{W}_2]$ and stacked end-effector wrenches $\mathbf{f} = [\mathbf{f}_1^T\;\mathbf{f}_2^T]^T$:

$$\mathbf{w}_O = \mathbf{W}\mathbf{f}, \qquad \mathbf{f}_{int} = \left(\mathbf{I} - \mathbf{W}^{+}\mathbf{W}\right)\mathbf{f}$$

where $\mathbf{W}^{+}$ is the Moore-Penrose pseudoinverse. Compliance (impedance control) or a compliant gripper/fixture is typically used so small position errors between robots do not generate large internal forces.

**Example**

Compute each robot's target pose from a commanded object pose, using homogeneous transforms.

```python
# dual_arm.py
import numpy as np

def make_T(R, p):
    T = np.eye(4)
    T[:3, :3], T[:3, 3] = R, p
    return T

def Rz(a):
    c, s = np.cos(a), np.sin(a)
    return np.array([[c, -s, 0], [s, c, 0], [0, 0, 1]])

# Grasp offsets: robot 1 holds the left end, robot 2 the right end (object frame -> tool frame)
G1 = make_T(Rz(0.0),    [-0.40, 0, 0])
G2 = make_T(Rz(np.pi),  [ 0.40, 0, 0])

def tool_targets(T_obj):
    return T_obj @ G1, T_obj @ G2   # world-frame tool poses

T_obj = make_T(Rz(np.deg2rad(30)), [0.6, 0.2, 0.5])
T1, T2 = tool_targets(T_obj)
print(np.round(T1[:3, 3], 3), np.round(T2[:3, 3], 3))
```

**Output**

The two printed positions are the world-frame tool positions, separated by the grasp span (0.8 m) along the object's x-axis rotated 30 degrees about z.

**Key Points**

- The grasp offsets must be calibrated, and the **inter-robot calibration** (robot base to robot base transform) is a dominant source of error. Calibrate with a shared measurement (e.g., laser tracker, touch-probe on a common artifact) and re-verify after any collision or relocation.
- Use compliance in the grasp or controller to absorb residual kinematic mismatch.

### Calibration of Multi-Robot Cells

Accurate coordination depends on a common world frame.

1. **Robot-to-world calibration:** determine each base frame $\mathbf{T}_{W}^{B_i}$ using a measurement system or a shared calibration artifact.
2. **Tool calibration (TCP):** per-tool pose relative to the flange for each robot.
3. **Workpiece/fixture frames:** shared frames, taught or measured once, referenced by all robots.
4. **Verification:** command both robots to the same physical reference point (with safe offsets) and measure residuals.

Given point pairs measured in both robot frames ($\mathbf{a}_k$ in frame A, $\mathbf{b}_k$ in frame B), the rigid transform $(\mathbf{R}, \mathbf{t})$ minimizing $\sum_k \lVert \mathbf{R}\mathbf{a}_k + \mathbf{t} - \mathbf{b}_k \rVert^2$ has a closed-form SVD (Kabsch) solution.

**Example**

```python
# kabsch.py
import numpy as np

def rigid_transform(A, B):
    """A, B: (N,3) corresponding points. Returns R (3x3), t (3,), rms residual."""
    ca, cb = A.mean(0), B.mean(0)
    H = (A - ca).T @ (B - cb)
    U, _, Vt = np.linalg.svd(H)
    D = np.diag([1, 1, np.sign(np.linalg.det(Vt.T @ U.T))])   # reflection guard
    R = Vt.T @ D @ U.T
    t = cb - R @ ca
    rms = np.sqrt(np.mean(np.sum((A @ R.T + t - B) ** 2, axis=1)))
    return R, t, rms
```

**Key Points**

- Use at least four well-spread, non-coplanar points. More points average out measurement noise.
- Track the residual RMS as a health metric. A rising value signals drift, a loosened base, or a damaged tool.

### Communication and Integration Interfaces

| Interface | Role in coordination | Notes |
| --- | --- | --- |
| Fieldbus I/O (PROFINET, EtherNet/IP, EtherCAT, Modbus TCP) | Handshake bits, mode and status words | Deterministic; first choice for interlocks and handshakes |
| OPC UA | Structured data, recipes, supervisory commands, diagnostics | Better for data models than hard real-time |
| Vendor socket/RTDE-style interfaces | Streaming state, setpoints | Vendor-specific; check update rates and semantics |
| ROS 2 (DDS) | Perception-rich, research, or flexible cells | Not safety-rated; configure QoS, use watchdogs |
| MQTT / message brokers | Telemetry and cell-to-MES events | Not for control-critical timing |
| Safety fieldbus (PROFIsafe, CIP Safety, FSoE) | Safety signals between safety PLC and robots | Required for safety-rated interlocks over a network |

#### Command/Status Interface Contract

Define a small, uniform interface for every robot so the supervisor is vendor-agnostic:

```yaml
# robot_interface.yaml (conceptual contract)
commands:
  - start_program: {args: [program_id, job_id]}
  - pause
  - resume
  - abort
  - request_zone: {args: [zone_id]}
  - release_zone: {args: [zone_id]}
status:
  - state: [IDLE, RUNNING, PAUSED, FAULT, PROTECTIVE_STOP, ESTOP]
  - job_id
  - progress_percent
  - in_zone: [zone_id...]
  - safe_to_enter: [zone_id...]
  - fault_code
  - heartbeat_counter
timing:
  heartbeat_period_ms: 100
  heartbeat_timeout_ms: 500
```

**Key Points**

- Use a **heartbeat counter** and treat a stalled counter as a communication fault.
- Make commands level-triggered or acknowledged (request, ack, done, reset). Edge-only pulses are lost under network hiccups.

### Handshake Design Patterns

#### Four-Phase (Request/Acknowledge) Handshake

Used for signals between PLC and robot, or robot and robot:

1. Requester raises `REQ`.
2. Responder raises `ACK` after acting.
3. Requester drops `REQ` after seeing `ACK`.
4. Responder drops `ACK` after seeing `REQ` low.

The cycle returns to idle only when both signals are low, which makes it robust against missed edges.

```mermaid
sequenceDiagram
    participant Req as Requester
    participant Resp as Responder
    Req->>Resp: REQ = 1
    Resp->>Req: ACK = 1
    Req->>Resp: REQ = 0
    Resp->>Req: ACK = 0
    Note over Req,Resp: Both low: cycle complete, ready for the next request
```

**Example**

Part-handoff state machine for a producer robot (R1) and a consumer robot (R2) at a shared transfer fixture:

```python
# handoff.py
from enum import Enum, auto


class H(Enum):
    R1_PLACING = auto()
    R1_RETRACTING = auto()
    PART_READY = auto()
    R2_PICKING = auto()
    R2_RETRACTING = auto()
    FREE = auto()


class Handoff:
    """Supervisor-side model of one transfer fixture. Inputs come from robot status
    words and a part-presence sensor; outputs are permissions."""

    def __init__(self):
        self.state = H.FREE

    def step(self, r1_done_placing, r1_clear, part_present, r2_done_picking, r2_clear):
        s = self.state
        if s == H.FREE and part_present is False:
            self.state = H.R1_PLACING
        elif s == H.R1_PLACING and r1_done_placing:
            self.state = H.R1_RETRACTING
        elif s == H.R1_RETRACTING and r1_clear and part_present:
            self.state = H.PART_READY
        elif s == H.PART_READY:
            self.state = H.R2_PICKING
        elif s == H.R2_PICKING and r2_done_picking and not part_present:
            self.state = H.R2_RETRACTING
        elif s == H.R2_RETRACTING and r2_clear:
            self.state = H.FREE
        return self.state

    def permissions(self):
        return {
            "r1_may_enter": self.state in (H.FREE, H.R1_PLACING),
            "r2_may_enter": self.state in (H.R2_PICKING,),
        }
```

**Key Points**

- Permissions derive from **sensed state** (part presence, robot clear signals), not only from commanded intent.
- Never allow both `r1_may_enter` and `r2_may_enter` simultaneously. Assert this invariant in code and test it.

### Fault Handling and Recovery

Multi-robot cells have more failure combinations than single-robot cells: one robot faults while the other holds a shared part, a communication link drops mid-handoff, or one robot's protective stop leaves the other waiting.

| Failure | Required response |
| --- | --- |
| One robot faults outside shared zones | Others complete or park at safe points per policy; cell enters degraded or stopped state |
| Robot faults inside shared zone | Zone remains locked; other robots hold outside; operator/safe recovery clears |
| Heartbeat loss to one robot | Treat as fault; stop dependent operations; safety layer independent |
| Part lost during handoff | Both robots to known safe poses; reconcile part state (sensor-verified) before restart |
| Sensor failure at transfer | Fail to "not safe to proceed" |
| Network partition between supervisor and robots | Robots complete current safe motion, then hold; no new zone grants |

Design principles:

- **Defined safe states** per robot (e.g., hold, retract to park pose, power down) and per cell.
- **Recovery is a procedure:** verify physical state, reconcile software state with sensed reality, require operator acknowledgement, then resume from a known synchronization point.
- **Checkpointing:** record job and sequence progress persistently so a restart does not repeat or skip operations.

### Safety Considerations

Multi-robot cells combine all single-robot hazards with inter-robot collisions and shared-zone interactions.

- **Risk assessment** covers robot-to-robot hazards, trapping of a person between robots or between a robot and fixture, and unexpected simultaneous motion.
- **Zone interlocks** between robots are safety functions when a person could be harmed by their failure, so implement them in the safety PLC or via safety-rated robot I/O (typically evaluated against ISO 13849-1 performance level requirements derived from the risk assessment).
- **Software axis/Cartesian limiting** configured in each robot's safety controller prevents a robot from entering a zone it does not own, even if the application logic errs.
- **Light curtains / area scanners** protect personnel access points. Define behavior when an operator enters the cell while only some robots are in hazardous states.
- **Lockout and maintenance modes:** per-robot isolation so one robot can be serviced while others run only when guarding and procedures support it.
- Standards context: ISO 10218-2 (robot systems and integration), ISO 12100 (risk assessment), ISO 13849-1 / IEC 62061 (functional safety), IEC 62443 (cybersecurity). [Unverified] Some of these standards have newer editions; confirm the edition applicable in your jurisdiction.

### Simulation and Virtual Commissioning

| Level | Purpose | Tools |
| --- | --- | --- |
| Kinematic offline simulation | Reachability, collision, cycle time estimates | Vendor tools (RoboDK, RobotStudio, Process Simulate, Visual Components) |
| Co-simulation with PLC | Run real PLC logic against simulated robots and I/O | PLCSIM-type tools, soft PLCs, OPC UA bridges |
| Physics simulation | Contact, grasping, dynamics | Gazebo, Isaac Sim, MuJoCo, Webots |
| Hardware-in-the-loop | Real PLC and I/O hardware with simulated plant | HIL benches |

**Example**

A property-based test of the zone manager invariant, which is a cheap and valuable pre-commissioning check:

```python
# test_zone_invariants.py  (requires: pip install hypothesis pytest)
from hypothesis import given, strategies as st
from zone_manager import ZoneManager

ROBOTS = ["R1", "R2", "R3"]
op = st.tuples(st.sampled_from(["request", "release"]),
               st.sampled_from(ROBOTS), st.just("S"))

@given(st.lists(op, max_size=200))
def test_at_most_one_owner(ops):
    zm = ZoneManager(["S"])
    for kind, robot, zone in ops:
        getattr(zm, kind)(robot, zone)
        owners = [r for r in ROBOTS if zm._owner[zone] == r]
        assert len(owners) <= 1
```

**Key Points**

- Simulation validates logic and geometry. It does not replace measurement of real stopping distances, latencies, and calibration residuals on the physical cell.
- Run fault-injection scenarios in simulation: drop heartbeats, delay messages, kill a robot mid-zone, and verify safe behavior.

### Performance and Throughput Analysis

Key metrics:

| Metric | Definition |
| --- | --- |
| Cycle time | Time per completed unit, steady state |
| Robot utilization | Busy time divided by available time, per robot |
| Zone wait ratio | Time spent waiting for zones divided by cycle time |
| Blocking/starvation | Time a robot idles because upstream or downstream is not ready |
| Handshake latency | Request-to-grant and ack round trip |

The cell throughput is bounded by the slowest stage (the bottleneck). For a pipeline of $k$ stages with processing times $p_1,\dots,p_k$ and enough buffering, throughput is

$$\Theta \approx \frac{1}{\max_i p_i}$$

so balancing task allocation to equalize stage times, and shrinking shared-zone occupancy time, usually yields larger gains than speeding up one robot.

**Key Points**

- High zone wait ratios indicate over-coarse zones or poorly balanced task allocation. Split zones, re-time approach/retreat moves, or add buffering.
- Buffers (conveyor accumulation, staging fixtures) decouple robots and absorb variation, at the cost of floor space and WIP.

### Observability

Capture, with timestamps from the synchronized clock:

- Per-robot state transitions and fault codes
- Zone request, grant, release, and wait durations
- Handshake signal edges and latencies
- Job IDs and part serial numbers across robots (genealogy)
- Heartbeat jitter and communication errors

A single **correlation ID** per job, propagated across robots and the MES, makes cross-robot root-cause analysis tractable.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Edge-triggered handshakes | Missed signals, hangs | Four-phase, level-based handshakes with heartbeat |
| Zone released on timeout without confirming clearance | Collision | Require sensed/safety-confirmed clear state |
| Coordination logic is the only interlock | Unsafe on software fault | Independent safety-rated interlock |
| Inter-robot calibration neglected | Drifting accuracy, internal forces in cooperative tasks | Calibrate, track residuals, re-verify after incidents |
| Over-large shared zones | Serialization, low throughput | Partition zones, optimize approach paths |
| No defined behavior for partial faults | Unpredictable states | Explicit degraded modes and recovery procedures |
| Mixed vendors without a common interface contract | Brittle integration | Uniform command/status contract and adapters |
| Ignoring clock skew between controllers | Misaligned logs; tight-coupling errors | Time sync and monotonic timestamps |
| Unverified assumptions about repeatability | Offline schedules fail at runtime | Runtime interlocks plus buffers |

### Deployment Checklist

- [ ] Coupling class identified per task pair (independent, shared-resource, handoff, coordinated)
- [ ] Architecture selected and failure behavior documented
- [ ] Zones defined, with logical, controller, and safety-layer enforcement
- [ ] Handshakes use acknowledged, level-based signaling with heartbeats
- [ ] Deadlock prevention strategy chosen and verified (ordering or offline analysis)
- [ ] Inter-robot and tool calibration complete, residuals recorded
- [ ] Clock synchronization verified where tight coupling exists
- [ ] Safe states and recovery procedures defined for every fault class
- [ ] Safety interlocks validated, and risk assessment updated for multi-robot hazards
- [ ] Fault-injection tests passed in simulation and on hardware
- [ ] Telemetry and correlation IDs enabled
- [ ] Change control covers program, zone, and timing changes

**Conclusion**

Multi-robot cell coordination combines scheduling, resource arbitration, motion timing, and safety into one engineering problem. Reliable cells keep a clear separation between orchestration logic (who does what and when) and certified safety enforcement (what must never happen), derive timing from measured data, and treat faults and recovery as primary design cases. Most practical gains come from balanced task allocation, right-sized shared zones, and robust handshakes, while tightly coupled applications additionally depend on calibration quality and clock synchronization. Behavior of specific controllers, buses, and standard editions varies, so verify against vendor documentation and the applicable standards for each deployment.

**Related Topics**

- Robot-PLC integration over PROFINET, EtherNet/IP, and EtherCAT
- Safety PLC programming and PROFIsafe/CIP Safety zone interlocks
- Collaborative Robot Application Development
- Offline programming and virtual commissioning of robot cells
- Multi-robot motion planning (prioritized, conflict-based, and composite-space methods)
- Cooperative manipulation and impedance/admittance control
- Hand-eye and multi-robot calibration methods
- OPC UA information models for robotics (companion specifications)
- Behavior trees and HTN planning for multi-robot task orchestration
- Fleet management and mobile manipulator coordination
- Digital twins and cell performance analytics
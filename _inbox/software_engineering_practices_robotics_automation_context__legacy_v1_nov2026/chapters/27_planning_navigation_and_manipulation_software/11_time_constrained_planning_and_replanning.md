## Time Constrained Planning and Replanning


Time-constrained planning is the discipline of producing the best available plan within a hard or soft deadline. Replanning is the closed-loop counterpart: revising a plan when the world, the robot state, or the goal changes. For robots in dynamic environments (mobile bases, manipulators, aerial vehicles, mobile manipulators), a plan that arrives late is often as useless as no plan. The engineering problem is therefore not only which algorithm to run, but how to bound latency, reuse prior computation, decide when to replan, and switch plans safely while the robot is moving.

**Key Points**

- A planner's value is a function of quality and latency. Anytime algorithms (RRT*, Anytime Repairing A*, informed sampling, trajectory optimizers) return a valid answer at any interruption point and improve it with more time.
- Time budgets must be allocated across the whole pipeline (perception, planning, trajectory generation, validation, handoff to the controller), not only to the search itself.
- Incremental replanning (D* Lite, LPA*, plan repair, tree reuse) reuses previous search effort and is typically much cheaper than planning from scratch when changes are local [Inference: gains depend on how much of the search space is invalidated].
- Replanning must start from the state the robot will be in when the new plan takes effect (a *predicted* start state), not the state at the moment planning began.
- Replace plans with a stitching rule: keep the committed prefix of the old trajectory, plan from its endpoint, and swap only after the new plan has been validated.
- Always keep a fallback ladder: previous valid plan, then a safe-stop trajectory, then an operator alert.
- Hysteresis and commitment prevent oscillation between near-equal alternatives (plan thrashing).
- Measure planning latency distributions (p50, p95, p99, max), not means. Real-time safety depends on tail latency.

---

### Problem Formulation

#### Real-Time Classes

| Class | Consequence of a missed deadline | Typical strategy |
| --- | --- | --- |
| Hard | Unsafe state or system fault | Bounded-time algorithms, precomputed fallbacks, safety controller independent of the planner |
| Firm | Result is useless but no hazard | Discard the late result, keep executing the previous plan |
| Soft | Quality degrades with lateness | Anytime refinement, adaptive budgets |

#### Cycle Budget

Let $T_{cyc}$ be the replanning period. The planner's usable compute time is what remains after the other stages:

$$T_{plan} \le T_{cyc} - T_{percept} - T_{valid} - T_{handoff} - T_{margin}$$

The robot continues to move during planning, so the new plan must be anchored at the state predicted at the switch time $t_s = t_0 + T_{plan} + T_{handoff}$:

$$x_{start} = \phi\big(x(t_0),\, u_{committed}(t_0 \to t_s)\big)$$

where $\phi$ propagates the current state through the committed portion of the old plan (or the controller's tracked reference). Planning from $x(t_0)$ instead creates a discontinuity at the switch.

#### Anytime Planning and Performance Profiles

An anytime planner has a quality function $Q(t)$ that is non-decreasing in computation time $t$. A common model is diminishing returns:

$$Q(t) = Q_{\infty} - (Q_{\infty} - Q_0)\, e^{-t/\tau}$$

Here $Q_0$ is the first-solution quality, $Q_\infty$ the asymptotic quality, and $\tau$ a problem-dependent time constant. Given a utility that trades quality against delay, $U(t) = Q(t) - c\,t$, the optimal stopping time satisfies $Q'(t^*) = c$. This is a modeling aid rather than a measured law [Inference]. In practice, the performance profile is recorded empirically per environment class and used to choose budgets.

Sampling-based planners have a success probability that depends on time. For a probabilistically complete planner with per-iteration success probability $p$ (a simplification), the probability of finding a solution within $n$ iterations is $1-(1-p)^n$. Real planners violate the independence assumption, so this is useful only for intuition.

---

### Algorithm Families

| Family | Time behavior | Replanning support | Typical use | Caveats |
| --- | --- | --- | --- | --- |
| Weighted A* / ARA* | Anytime via decreasing inflation $\epsilon$; solution cost bounded by $\epsilon \cdot C^*$ | Reuses search effort across $\epsilon$ iterations | Grid/lattice navigation | Heuristic quality dominates performance |
| Anytime Repairing A* + incremental (AD*) | Anytime and incremental | Handles map changes | Dynamic outdoor navigation | More complex implementation |
| D* Lite / LPA* | Fast repair for local changes | Searches backward from the goal and updates affected states | Mobile robots with changing costmaps | Memory grows with explored states |
| RRT / RRT-Connect | Fast first solution | Via tree reuse or restart | High-DoF manipulation, quick feasibility | Paths are jagged; no optimality |
| RRT* / Informed RRT* / BIT* | Asymptotically optimal; anytime | Subtree pruning on invalidation | Quality-sensitive planning | Slower convergence; sample rejection after the first solution |
| Lifelong planning on roadmaps (PRM, lazy PRM) | Query time is small after construction | Edge re-validation | Repeated queries in a static workspace | Stale roadmaps in dynamic scenes |
| Trajectory optimization (CHOMP, STOMP, TrajOpt, MPC) | Iteration-bounded, warm-startable | Warm start from the previous solution | Smooth dynamically feasible motion | Local minima, needs a good seed |
| Local planners (DWA, TEB, MPPI, Frenet candidates) | Fixed cost per cycle | Naturally receding-horizon | Reactive obstacle avoidance | Myopic without a global guide |
| Reactive/safety layers (velocity obstacles, control barrier functions) | Constant time | Per-cycle | Last-line collision avoidance | Can deadlock; need a global planner above |

#### Hierarchical Structure

Production systems layer these approaches by time scale:

```mermaid
flowchart TD
    A["Global planner<br/>seconds, anytime, incremental"] --> B["Local planner / MPC<br/>10-100 ms, receding horizon"]
    B --> C["Trajectory tracker<br/>1-10 ms"]
    C --> D["Safety layer<br/>sub-ms to few ms, always on"]
    E["Perception / world model"] --> A
    E --> B
    E --> D
    F["Replan trigger monitor"] --> A
    F --> B
```

The rates shown are typical orders of magnitude [Inference] and depend on the platform.

---

### Reference Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 470" width="900" height="470" role="img" aria-label="Time-Constrained Planning and Replanning Loop (svg_diagram)">
<title>Time-Constrained Planning and Replanning Loop (svg_diagram)</title>
<rect x="0" y="0" width="900" height="470" fill="#ffffff" />
<text x="450" y="30" text-anchor="middle" font-family="Arial, sans-serif" font-size="17" font-weight="bold" fill="#212121">Time-Constrained Planning and Replanning Loop (svg_diagram)</text>
<rect x="30" y="60" width="240" height="90" rx="8" fill="#e3f2fd" stroke="#1565c0" stroke-width="1.5" />
<text x="150" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#0d47a1">World Model</text>
<text x="150" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#263238">costmap / planning scene</text>
<text x="150" y="128" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#263238">change detection, timestamps</text>
<rect x="330" y="60" width="240" height="90" rx="8" fill="#fff3e0" stroke="#ef6c00" stroke-width="1.5" />
<text x="450" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#e65100">Replan Trigger Monitor</text>
<text x="450" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#263238">invalidation, deviation, goal change</text>
<text x="450" y="128" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#263238">hysteresis and rate limiting</text>
<rect x="630" y="60" width="240" height="90" rx="8" fill="#e8f5e9" stroke="#2e7d32" stroke-width="1.5" />
<text x="750" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1b5e20">Anytime Planner</text>
<text x="750" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#263238">deadline-bounded search</text>
<text x="750" y="128" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#263238">warm start, best-so-far result</text>
<rect x="630" y="230" width="240" height="90" rx="8" fill="#f3e5f5" stroke="#6a1b9a" stroke-width="1.5" />
<text x="750" y="258" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#4a148c">Validate and Time-Parameterize</text>
<text x="750" y="280" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#263238">collision, limits, smoothing</text>
<text x="750" y="298" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#263238">cost comparison with current plan</text>
<rect x="330" y="230" width="240" height="90" rx="8" fill="#e0f7fa" stroke="#00838f" stroke-width="1.5" />
<text x="450" y="258" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#006064">Plan Switcher</text>
<text x="450" y="280" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#263238">stitch at committed prefix end</text>
<text x="450" y="298" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#263238">atomic swap, versioned plans</text>
<rect x="30" y="230" width="240" height="90" rx="8" fill="#fce4ec" stroke="#ad1457" stroke-width="1.5" />
<text x="150" y="258" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#880e4f">Controller and Safety</text>
<text x="150" y="280" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#263238">tracking, safe-stop fallback</text>
<text x="150" y="298" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#263238">independent collision guard</text>
<line x1="270" y1="105" x2="330" y2="105" stroke="#37474f" stroke-width="2" marker-end="url(#tcpArr)" />
<line x1="570" y1="105" x2="630" y2="105" stroke="#37474f" stroke-width="2" marker-end="url(#tcpArr)" />
<line x1="750" y1="150" x2="750" y2="230" stroke="#37474f" stroke-width="2" marker-end="url(#tcpArr)" />
<line x1="630" y1="275" x2="570" y2="275" stroke="#37474f" stroke-width="2" marker-end="url(#tcpArr)" />
<line x1="330" y1="275" x2="270" y2="275" stroke="#37474f" stroke-width="2" marker-end="url(#tcpArr)" />
<path d="M150,320 L150,400 L150,400 L450,400 L450,150" fill="none" stroke="#c62828" stroke-width="2" stroke-dasharray="7,5" marker-end="url(#tcpArr)" />
<text x="300" y="392" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#c62828">robot state and tracking error feedback</text>
<path d="M150,230 L150,190 L450,190" fill="none" stroke="#c62828" stroke-width="1.5" stroke-dasharray="4,4" />
</svg>

#### Replanning Cycle

```mermaid
sequenceDiagram
    participant WM as World Model
    participant TM as Trigger Monitor
    participant PL as Anytime Planner
    participant VA as Validator
    participant SW as Plan Switcher
    participant CT as Controller
    WM->>TM: map or scene update
    TM->>TM: check invalidation and hysteresis
    TM->>PL: replan request (predicted start, deadline)
    PL->>PL: warm start, search until deadline
    PL-->>VA: best-so-far plan
    VA-->>SW: validated and time-parameterized plan
    SW->>CT: swap at committed-prefix end
    CT-->>TM: state and tracking error
```

---

### Time Budgeting and Deadline Management

#### Budget Allocation

A rolling budget divides the cycle among stages and keeps a safety margin. Illustrative numbers for a 10 Hz global replanning loop (100 ms cycle):

| Stage | Budget | Note |
| --- | --- | --- |
| Perception and world-model update | 20 ms | Often asynchronous; use the latest snapshot |
| Trigger evaluation | 2 ms | Cheap checks only |
| Planning | 50 ms | Hard deadline passed into the planner |
| Validation and time parameterization | 15 ms | Must also be bounded |
| Handoff and margin | 13 ms | Includes middleware latency |

These numbers are placeholders. Measure each stage on target hardware.

#### Monotonic Clocks and Deadlines

Use a monotonic clock for budgeting. Wall-clock time can jump (NTP adjustments) and simulation time can pause or scale.

```python
import time
from dataclasses import dataclass

@dataclass
class Deadline:
    t_end: float                       # monotonic seconds

    @classmethod
    def after(cls, seconds: float) -> "Deadline":
        return cls(time.monotonic() + seconds)

    def remaining(self) -> float:
        return self.t_end - time.monotonic()

    def expired(self) -> bool:
        return self.remaining() <= 0.0

    def child(self, fraction: float) -> "Deadline":
        """Sub-deadline for a stage: a fraction of what remains."""
        return Deadline(time.monotonic() + max(0.0, self.remaining()) * fraction)
```

Pass the `Deadline` into every stage rather than a bare timeout, so the pipeline-level budget is enforced end to end. Check it inside inner loops at a coarse granularity (every few hundred iterations) to keep clock-read overhead low.

#### Adaptive Budgeting

Track recent latency and adjust the allowed planning time:

$$T_{plan}^{(k+1)} = \mathrm{clip}\Big(\hat{T}_{p95}^{(k)} + m,\ T_{min},\ T_{max}\Big)$$

where $\hat T_{p95}$ is a running estimate of the 95th-percentile planning time and $m$ is a margin. If the budget is repeatedly hit with no improvement, escalate to a different strategy (coarser resolution, relaxed goal tolerance, a different planner) instead of simply extending time.

---

### Anytime and Incremental Search

#### ARA* Core Idea

ARA* runs weighted A* with a heuristic inflation factor $\epsilon \ge 1$ and decreases $\epsilon$ over iterations. The node priority is

$$f(s) = g(s) + \epsilon \cdot h(s)$$

and each solution found with a given $\epsilon$ has cost at most $\epsilon \cdot C^*$ when $h$ is admissible and consistent. Search effort is reused across iterations by tracking inconsistent states. A time-boxed schedule is shown below as a simplified illustration. The standard algorithm reuses the search effort rather than restarting.

```python
import heapq, itertools, math, time

def weighted_astar(grid, start, goal, eps, deadline):
    """Simplified weighted A* on a 4-connected grid; returns (path, cost) or (None, inf).
    Restarts per call. Production ARA* reuses state between epsilon values."""
    H, W = len(grid), len(grid[0])
    def h(p): return abs(p[0]-goal[0]) + abs(p[1]-goal[1])
    g = {start: 0.0}
    parent = {}
    tie = itertools.count()
    open_ = [(eps * h(start), next(tie), start)]
    closed = set()
    it = 0
    while open_:
        it += 1
        if it % 256 == 0 and time.monotonic() > deadline:
            return None, math.inf
        _, _, u = heapq.heappop(open_)
        if u in closed:
            continue
        closed.add(u)
        if u == goal:
            path = [u]
            while u in parent:
                u = parent[u]; path.append(u)
            return path[::-1], g[goal]
        for dx, dy in ((1,0),(-1,0),(0,1),(0,-1)):
            v = (u[0]+dx, u[1]+dy)
            if not (0 <= v[0] < H and 0 <= v[1] < W) or grid[v[0]][v[1]]:
                continue
            ng = g[u] + 1.0
            if ng < g.get(v, math.inf):
                g[v], parent[v] = ng, u
                heapq.heappush(open_, (ng + eps * h(v), next(tie), v))
    return None, math.inf

def anytime_plan(grid, start, goal, budget_s, eps_schedule=(5.0, 3.0, 2.0, 1.5, 1.0)):
    t_end = time.monotonic() + budget_s
    best_path, best_cost, best_eps = None, math.inf, None
    for eps in eps_schedule:
        if time.monotonic() >= t_end:
            break
        path, cost = weighted_astar(grid, start, goal, eps, t_end)
        if path is not None and cost < best_cost:
            best_path, best_cost, best_eps = path, cost, eps
    return best_path, best_cost, best_eps    # best-so-far, plus its suboptimality bound
```

The returned $\epsilon$ communicates a quality guarantee (cost $\le \epsilon C^*$ under the stated heuristic assumptions) that downstream logic can log or use to decide whether a refinement is worth waiting for.

#### D* Lite for Dynamic Costmaps

D* Lite searches backward from the goal and maintains, for each state, a cost-to-goal estimate $g(s)$ and a one-step lookahead $rhs(s)$:

$$rhs(s) = \min_{s' \in succ(s)} \big( c(s,s') + g(s') \big)$$

A state is locally inconsistent when $g(s) \ne rhs(s)$. Priority uses a two-part key that includes a drift term $k_m$ that accumulates as the robot moves:

$$k(s) = \big[\min(g(s), rhs(s)) + h(s_{start}, s) + k_m,\ \ \min(g(s), rhs(s))\big]$$

When edge costs change, only the affected states are inserted into the queue and re-expanded. The cost of repair scales with the size of the affected region rather than the whole map [Inference: favorable when changes are local and near the robot's current position; behind the robot they matter little].

Practical guidance:

- Search from the goal toward the robot so that the robot's motion changes only the start, not the search tree.
- Batch costmap updates and apply them once per cycle. Per-cell updates thrash the queue.
- Cap expansions per cycle and keep a valid fallback path from the previous cycle if the cap is hit.

#### Sampling-Based Anytime Behavior

For RRT*-family planners, after the first solution is found:

- **Informed sampling:** restrict samples to the prolate hyperspheroid of states that could improve the current best cost $c_{best}$:

$$\{x : \lVert x - x_s \rVert + \lVert x - x_g \rVert \le c_{best}\}$$

- **Pruning:** remove tree vertices that cannot lie on a better path. This bounds memory over long runs.
- **Termination:** stop on deadline, on a cost-improvement stall (for example, less than a fraction of improvement over a window), or when a quality target is reached.

In MoveIt 2 with OMPL, time-bounded planning is configured through `allowed_planning_time` and `planning_attempts`. Asymptotically optimal planners can be run with a time budget and, depending on the OMPL configuration, a simplification pass. Verify the available parameter names and defaults for the installed version [version-dependent].

#### Trajectory Optimization Under a Time Budget

Iterative optimizers are naturally anytime: each iteration yields a candidate trajectory. A deadline-aware loop returns the best feasible iterate.

```python
import numpy as np, time

def optimize_trajectory(traj0, cost_fn, grad_fn, is_feasible, deadline, step=0.05, max_iter=500):
    """traj0: (T, dof) seed (a warm start from the previous plan is typical).
    Returns the best feasible iterate found before the deadline."""
    traj = traj0.copy()
    best = traj0.copy() if is_feasible(traj0) else None
    best_cost = cost_fn(best) if best is not None else np.inf
    for it in range(max_iter):
        if it % 5 == 0 and time.monotonic() > deadline:
            break
        traj = traj - step * grad_fn(traj)
        traj[0], traj[-1] = traj0[0], traj0[-1]            # keep endpoints fixed
        if is_feasible(traj):
            c = cost_fn(traj)
            if c < best_cost:
                best, best_cost = traj.copy(), c
    return best, best_cost       # None means no feasible iterate; caller falls back
```

Warm-starting from the shifted previous solution (dropping the executed prefix and extending the tail) typically converges in fewer iterations than a cold start [Inference]. Always check feasibility (limits, collisions) of the returned iterate. An unconverged optimizer iterate is not guaranteed collision-free.

---

### Replanning Triggers and Policy

#### Trigger Taxonomy

| Trigger | Detection | Typical response |
| --- | --- | --- |
| Plan invalidated by new obstacle | Swept-volume or edge re-check on the remaining plan | Repair or replan from the predicted state |
| Tracking deviation exceeds threshold | $\lVert x - x_{ref} \rVert > \delta$ | Replan from the current state or re-anchor the reference |
| Goal changes | New goal message | Replan; retain the old plan until the new one is validated |
| Plan quality degradation | Cost-to-go of the remaining plan grows relative to a fresh estimate | Opportunistic replan at low priority |
| Time-based refresh | Periodic timer | Cheap; catches drift missed by event triggers |
| Sensor or model confidence change | Localization covariance growth, map age | Slow down, replan with inflated margins |

#### Hysteresis and Rate Limiting

Without commitment, small perturbations flip the planner between near-equal homotopy classes (left of an obstacle, then right), causing oscillation. A replacement rule with hysteresis:

$$\text{switch if } \ C_{new} \le (1-\eta)\, C_{cur} \quad \text{or} \quad \text{plan invalid}$$

where $\eta \in (0,1)$ is a margin (for example a few percent) [Inference: tuning value]. Combine this with a minimum interval between non-emergency replans and exponential backoff when consecutive replans fail.

```python
import time
from dataclasses import dataclass

@dataclass
class TriggerConfig:
    min_interval_s: float = 0.2
    improvement_ratio: float = 0.05     # eta: required relative cost improvement
    max_deviation: float = 0.15         # meters, illustrative
    backoff_base_s: float = 0.2
    backoff_max_s: float = 3.0

class ReplanTrigger:
    def __init__(self, cfg: TriggerConfig):
        self.cfg = cfg
        self.last_replan = -1e9
        self.fail_count = 0

    def _interval(self) -> float:
        if self.fail_count == 0:
            return self.cfg.min_interval_s
        return min(self.cfg.backoff_max_s,
                   self.cfg.backoff_base_s * (2 ** (self.fail_count - 1)))

    def should_replan(self, plan_valid: bool, deviation: float, goal_changed: bool) -> str | None:
        now = time.monotonic()
        if not plan_valid:
            return "invalid"                         # emergency: bypasses rate limit
        if goal_changed:
            return "goal"
        if now - self.last_replan < self._interval():
            return None
        if deviation > self.cfg.max_deviation:
            return "deviation"
        return None

    def accept_new_plan(self, cost_new: float, cost_cur: float, cur_valid: bool) -> bool:
        return (not cur_valid) or cost_new <= (1.0 - self.cfg.improvement_ratio) * cost_cur

    def record(self, success: bool):
        self.last_replan = time.monotonic()
        self.fail_count = 0 if success else self.fail_count + 1
```

#### Validity Checking of the Remaining Plan

Checking only the next waypoint is insufficient. Validate the remaining plan along its time-parameterized swept volume against the latest world model, with a lookahead horizon matched to stopping distance and planner latency. Prioritize the near-future segment: it is the part that will be executed before a replan can complete.

---

### Plan Switching and Execution Handoff

#### Committed Prefix and Stitching

The robot executes the old plan while the new one is computed. Define a *commit horizon* $T_c$ at least as long as the worst-case planning latency plus handoff time:

$$T_c \ge T_{plan}^{max} + T_{handoff}^{max} + T_{margin}$$

The first $T_c$ seconds of the old plan are frozen. The new plan starts at the state at the end of the frozen prefix and is spliced there.

```python
import numpy as np

def stitch(old_t, old_x, new_t, new_x, t_switch, tol=1e-3):
    """old_*/new_*: time-stamped state samples (new plan starts at t_switch).
    Returns a combined trajectory; raises if the junction is discontinuous."""
    keep = old_t <= t_switch
    t_out = np.concatenate([old_t[keep], new_t])
    x_out = np.vstack([old_x[keep], new_x])
    x_old_at_switch = np.array([np.interp(t_switch, old_t, old_x[:, i])
                                for i in range(old_x.shape[1])])
    if np.linalg.norm(new_x[0] - x_old_at_switch) > tol:
        raise ValueError("junction discontinuity: new plan was not anchored at the predicted state")
    return t_out, x_out
```

For dynamic systems, check continuity of velocity (and acceleration where the controller requires it), not only position. A position-continuous but velocity-discontinuous splice produces a torque or acceleration spike.

#### Versioned Plans and Atomic Swap

Publish plans with an identifier and the anchor time. The controller swaps whole plans atomically and rejects plans whose anchor time has already passed.



```
# plan_interfaces/msg/TimedPlan.msg
std_msgs/Header header
uint64 plan_id
uint64 replaces_plan_id
builtin_interfaces/Time anchor_time       # time at which the first waypoint is valid
trajectory_msgs/JointTrajectory trajectory
float32 cost
uint8 status                              # 0 optimal-so-far, 1 feasible, 2 fallback
```

```python
class PlanSlot:
    """Single-writer, single-reader slot for the executing plan (e.g., guarded by a mutex or an atomic pointer)."""
    def __init__(self):
        self.current = None

    def try_swap(self, new_plan, now: float) -> bool:
        if new_plan.anchor_time < now:                 # stale: its start is already in the past
            return False
        if self.current and new_plan.replaces_plan_id != self.current.plan_id:
            return False                               # built on an outdated plan
        self.current = new_plan
        return True
```

#### Fallback Ladder

```mermaid
stateDiagram-v2
    [*] --> Executing
    Executing --> Replanning: trigger
    Replanning --> Executing: validated plan swapped in
    Replanning --> Degraded: deadline missed, keep previous plan if still valid
    Degraded --> Replanning: retry with backoff
    Degraded --> SafeStop: previous plan invalid or exhausted
    Replanning --> SafeStop: no valid plan and obstacle imminent
    SafeStop --> Replanning: stopped, request fresh plan
    SafeStop --> Escalate: retry budget exhausted
    Escalate --> [*]
```

Design principles for the ladder:

1. **Continue** on the previous plan while it remains valid and has horizon left.
2. **Degrade:** replan with relaxed parameters (larger tolerance, coarser resolution, reduced speed).
3. **Safe-stop:** a precomputed or on-the-fly braking trajectory that is guaranteed feasible given the current state and limits.
4. **Escalate:** alert an operator or a higher-level task planner.

A braking trajectory must be computed (or verified) at every switch, not assumed. The system should always hold a verified-safe continuation.

---

### Computation Reuse

| Technique | What is reused | Applies to | Cost of staleness |
| --- | --- | --- | --- |
| Search-tree reuse (D* Lite, LPA*) | Cost-to-go values | Graph search | Low if the changes are local |
| Tree pruning and rewiring (RRT* family) | Valid subtree rooted at the new start | Sampling planners | Requires re-validation of retained edges |
| Roadmap with lazy edge evaluation | Vertices and connectivity | Repeated queries | Edges re-checked at query time |
| Warm-started optimization | Previous trajectory as the seed | CHOMP, TrajOpt, MPC | May lock into a stale homotopy class |
| Plan library / experience (e.g., lightning-style retrieval) | Prior solutions repaired for new problems | Repetitive tasks | Repair step can fail; needs a from-scratch fallback |
| Precomputed motion primitives / lattices | Dynamically feasible edges | Kinodynamic planning | Resolution limits optimality |
| Cached collision results | Per-link or per-voxel checks | All | Invalidated by scene changes; use versioned caches |

The usual rule is to prefer the cheapest reuse that is *valid under the observed change*, and to fall back to a cold start when the change invalidates a large fraction of the reused structure. A simple heuristic is a threshold on the fraction of invalidated edges or states [Inference: tuning value].

---

### Receding-Horizon Methods (MPC and Local Planners)

Model predictive control converts planning into a repeated finite-horizon optimization:

$$\min_{u_{0:N-1}} \ \sum_{k=0}^{N-1} \ell(x_k, u_k) + \ell_N(x_N) \quad \text{s.t.}\ \ x_{k+1} = f(x_k,u_k),\ \ x_k \in \mathcal{X},\ \ u_k \in \mathcal{U}$$

Only the first control (or a short prefix) is applied, then the problem is re-solved from the new state. Time-bounding strategies:

- **Real-time iteration (RTI):** perform a single linearization and QP solve per cycle, using the shifted previous solution as the initial guess [Inference: widely used in embedded NMPC; verify suitability for your problem].
- **Iteration caps and early termination:** apply the best feasible iterate at the deadline.
- **Terminal constraints or cost-to-go:** provide stability and recursive feasibility intuition when paired with a global path or a terminal set. Without them, a short horizon can steer into dead ends.
- **Constraint softening:** use slack variables on state constraints so the problem stays feasible, with a large penalty and a separate hard safety layer for collisions.
- **Delay compensation:** propagate the measured state forward by the expected solve-plus-actuation latency before solving.

```python
import numpy as np

def mpc_step(x_meas, u_prev_seq, solve_fn, dynamics, latency_s, dt):
    """Compensate computation delay, warm start from the shifted previous solution."""
    n_delay = int(round(latency_s / dt))
    x0 = x_meas.copy()
    for k in range(min(n_delay, len(u_prev_seq))):     # propagate through already-committed controls
        x0 = dynamics(x0, u_prev_seq[k], dt)
    warm = np.vstack([u_prev_seq[n_delay + 1:], u_prev_seq[-1:]])   # shift and repeat the last control
    u_seq, ok = solve_fn(x0, warm)                     # solver with an internal iteration/time cap
    return (u_seq, ok)
```

A local planner (DWA, TEB, MPPI, or Frenet-frame candidate sampling) follows the same pattern with sampling instead of gradient-based optimization. Sampling-based MPC such as MPPI scales its candidate count to the time budget. Fewer rollouts means a noisier but still valid control, which makes the compute-quality trade-off explicit [Inference].

---

### Time Parameterization and Velocity Planning

Geometric paths must be converted to timed trajectories that respect velocity, acceleration, and (where required) jerk limits. The conversion is itself a time-bounded step.

- **Time-optimal path parameterization (TOPP, TOPP-RA, Ruckig-style online generators):** parameterize the path by $s\in[0,1]$ and find the fastest feasible $\dot s(s)$ under the limits. Online trajectory generators can produce jerk-limited motion in microseconds to low milliseconds [Inference: hardware- and DoF-dependent], which makes them suitable for in-loop re-timing.
- **Online replanning of the velocity profile:** when only the speed needs to change (for example, slowing for a dynamic obstacle), re-time the existing path instead of replanning geometry.
- **Speed scaling as a degradation mode:** reducing speed buys planning time and reduces stopping distance. The relationship between speed and allowed latency can be formalized: the robot must be able to stop within the validated free distance $d_{free}$:

$$d_{stop} = v\,T_{lat} + \frac{v^{2}}{2\,a_{brake}} \le d_{free}$$

Solving for $v$ gives the maximum speed consistent with the current latency budget:

$$v_{max} = a_{brake}\left(-T_{lat} + \sqrt{T_{lat}^{2} + \frac{2\,d_{free}}{a_{brake}}}\right)$$

Using a conservative $a_{brake}$ and the worst-case $T_{lat}$ (planner plus actuation) ties motion speed directly to the replanning deadline.

---

### Integration in ROS 2

#### Nav2 and MoveIt 2 Touchpoints

- **Nav2:** planner servers (for example, grid-based global planners) are invoked through an action interface, and the controller server runs a local controller at a fixed rate. Behavior trees decide when to trigger replanning (for example, periodically with `RateController`, or on failure through recovery branches). A global-path replanning rate and a local controller frequency are separate parameters. Verify the parameter and node names for your Nav2 release [version-dependent].
- **MoveIt 2:** planning requests carry `allowed_planning_time`, `num_planning_attempts`, and velocity/acceleration scaling factors. Execution is through trajectory execution managers or controller interfaces. The planning scene monitor provides the world snapshot, and `check_state_validity` or direct `planning_scene` queries support plan validation. Replanning on execution failure is typically orchestrated by the application (or by MoveIt Task Constructor / behavior trees) rather than being automatic.
- **Behavior trees:** express retry and fallback logic declaratively. A `RecoveryNode` or `Fallback` node implements the fallback ladder.

```xml
<root BTCPP_format="4">
  <BehaviorTree ID="NavigateWithReplanning">
    <PipelineSequence name="NavigateWithReplanning">
      <RateController hz="1.0">
        <RecoveryNode number_of_retries="2" name="ComputePath">
          <ComputePathToPose goal="{goal}" path="{path}" planner_id="GridBased"/>
          <ClearEntireCostmap name="ClearGlobalCostmap" service_name="global_costmap/clear_entirely_global_costmap"/>
        </RecoveryNode>
      </RateController>
      <RecoveryNode number_of_retries="3" name="FollowPath">
        <FollowPath path="{path}" controller_id="FollowPath"/>
        <ClearEntireCostmap name="ClearLocalCostmap" service_name="local_costmap/clear_entirely_local_costmap"/>
      </RecoveryNode>
    </PipelineSequence>
  </BehaviorTree>
</BehaviorTree>
</root>
```

This is a structural illustration. Node and port names differ across Nav2 versions, so check the installed behavior tree plugin list.

#### Executor and Callback Design

- Run planners in their own callback group or thread so a long planning call does not block TF, sensor, or controller callbacks. In `rclcpp` and `rclpy`, use a `MultiThreadedExecutor` with a reentrant or mutually exclusive callback group chosen deliberately.
- Use action servers for planning requests: they support feedback (best-so-far cost), cancellation (preempt on a newer goal), and result status.
- Use QoS profiles that favor freshness for state and sensor topics (best-effort, small history depth) and reliability for plan and goal messages.
- Stamp every plan with the planning start time and the world-model version it used, so consumers can detect staleness.

```python
import rclpy
from rclpy.action import ActionServer, CancelResponse, GoalResponse
from rclpy.callback_groups import ReentrantCallbackGroup
from rclpy.executors import MultiThreadedExecutor
from rclpy.node import Node
import time

class TimedPlannerNode(Node):
    def __init__(self):
        super().__init__("timed_planner")
        self.declare_parameter("default_budget_s", 0.05)
        self._cbg = ReentrantCallbackGroup()
        self._server = ActionServer(
            self, PlanPath, "plan_path",                       # PlanPath: project-defined action
            execute_callback=self._execute,
            goal_callback=lambda g: GoalResponse.ACCEPT,
            cancel_callback=lambda g: CancelResponse.ACCEPT,
            callback_group=self._cbg)

    def _execute(self, goal_handle):
        req = goal_handle.request
        budget = req.timeout_s or self.get_parameter("default_budget_s").value
        t_end = time.monotonic() + budget
        result, fb = PlanPath.Result(), PlanPath.Feedback()
        best, best_cost = None, float("inf")
        for plan, cost in self.improving_plans(req, t_end):   # generator yielding better plans over time
            if goal_handle.is_cancel_requested:               # preempted by a newer goal
                goal_handle.canceled()
                return result
            if cost < best_cost:
                best, best_cost = plan, cost
                fb.best_cost = float(cost)
                goal_handle.publish_feedback(fb)
        if best is None:
            result.success = False
            goal_handle.abort()
        else:
            result.success, result.path, result.cost = True, best, float(best_cost)
            goal_handle.succeed()
        return result

def main():
    rclpy.init()
    node = TimedPlannerNode()
    ex = MultiThreadedExecutor(num_threads=4)
    ex.add_node(node)
    ex.spin()
```

#### Real-Time Considerations

- Standard ROS 2 executors and DDS middleware are not hard real-time by themselves. For tight deadlines, keep the hard-real-time part (controller, safety limiter) in a real-time-configured loop (for example, a `ros2_control` controller on a PREEMPT_RT kernel with a scheduled thread) and treat planners as soft real-time producers [Inference: common architecture].
- Avoid dynamic memory allocation, unbounded containers, and blocking calls in the real-time loop. Pre-size buffers.
- Pin planning threads to cores separate from the control thread and avoid CPU frequency scaling surprises in benchmarks.
- Message serialization and transport add latency, so measure it. Intra-process communication or shared memory can reduce it where applicable [version-dependent].

---

### Dynamic Obstacles and Prediction

Static-world replanning treats a moving obstacle as a series of independent snapshots, which tends to produce reactive thrashing. Better options:

- **Space-time planning:** add time as a dimension, so the planner can reason that a corridor is blocked *now* but free *later*. State becomes $(x, y, t)$, and the cost of waiting is explicit.
- **Prediction-aware costs:** inflate costs along predicted obstacle trajectories with uncertainty growing over the horizon, for example a Gaussian with covariance $\Sigma(t)$ that increases with $t$.
- **Safe intervals (SIPP-style):** for a known set of moving obstacles, reduce the space-time search to intervals during which a state is collision-free.
- **Velocity obstacles and reciprocal methods:** compute the set of relative velocities that lead to collision within a time window $\tau$ and choose a velocity outside it. These are cheap enough for every control cycle and work well as the reactive layer under a slower global planner.
- **Control barrier functions:** enforce a forward-invariance condition via a small QP, so that the safety constraint $h(x)\ge 0$ is maintained:

$$\dot h(x,u) + \alpha\, h(x) \ge 0$$

Prediction horizons that exceed the reliability of the predictor lead to confident but wrong plans. Match the commitment horizon and the planned horizon to prediction quality [Inference].

---

### Manipulation-Specific Considerations

- **High-dimensional configuration spaces:** sampling-based planners dominate. Time-bound them with short per-query budgets (tens to hundreds of milliseconds is a common target for repeated moves [Inference]) and run multiple planners in parallel, taking the first valid or best result at the deadline.
- **Parallel planning portfolios:** launch several planners (or several random seeds) concurrently and cancel the rest once an acceptable plan is found. This reduces tail latency at the cost of CPU.
- **Planning scene staleness:** a manipulator plan is only as good as the collision model. Version the planning scene and re-validate the final trajectory against the newest snapshot immediately before execution.
- **Attached objects:** replanning mid-grasp must keep the attached-object geometry and the allowed collision matrix consistent with the current phase.
- **Cartesian segments:** approach and retreat motions are often straight-line Cartesian paths. These are cheap to replan (no search) and should be re-timed rather than replanned from scratch when the target shifts slightly.
- **Visual servoing and reactive refinement:** for small target errors, a closed-loop servo (differential IK with limits) corrects the pose faster than a global replan.
- **Mid-trajectory replanning:** the arm cannot stop instantaneously. Plan from the predicted state with nonzero velocity, and respect joint acceleration limits at the junction.

```python
import concurrent.futures as cf
import time

def portfolio_plan(problem, planners, budget_s):
    """Run several planners concurrently; return the best result available at the deadline.
    Note: a Python thread cannot be force-killed, so each planner must honor its own deadline."""
    t_end = time.monotonic() + budget_s
    best = None
    with cf.ThreadPoolExecutor(max_workers=len(planners)) as pool:
        futs = [pool.submit(p.plan, problem, t_end) for p in planners]
        for f in futs:
            remaining = max(0.0, t_end - time.monotonic())
            try:
                res = f.result(timeout=remaining)
            except cf.TimeoutError:
                continue
            except Exception:
                continue
            if res is not None and res.valid and (best is None or res.cost < best.cost):
                best = res
    return best
```

For CPU-bound planners in Python, use processes or a native-code planner, because the global interpreter lock limits thread-level parallelism. The pool above also waits for outstanding workers on exit, so planners must respect the deadline cooperatively.

---

### Testing, Benchmarking, and Validation

#### Latency Measurement

Record time per stage and plot distributions. Report p50, p95, p99, and max under representative load, not an average.

```python
import numpy as np, time
from contextlib import contextmanager
from collections import defaultdict

class StageTimer:
    def __init__(self):
        self.samples = defaultdict(list)

    @contextmanager
    def stage(self, name):
        t0 = time.perf_counter()
        try:
            yield
        finally:
            self.samples[name].append(time.perf_counter() - t0)

    def report(self):
        out = {}
        for k, v in self.samples.items():
            a = np.asarray(v) * 1e3
            out[k] = {"n": len(a), "p50_ms": float(np.percentile(a, 50)),
                      "p95_ms": float(np.percentile(a, 95)),
                      "p99_ms": float(np.percentile(a, 99)), "max_ms": float(a.max())}
        return out
```

#### Test Layers

- **Unit tests:** the deadline helper, trigger hysteresis, stitching continuity checks, and plan-slot staleness logic. Assert invariants (anchor time not in the past, junction continuity, monotonic timestamps).
- **Deadline tests:** inject artificial delays into planners and verify that the pipeline returns the best-so-far or the fallback within the budget plus a tolerance.
- **Property tests:** random worlds with a known feasible solution should produce a valid plan within a generous budget. Returned plans should never be in collision under the validator.
- **Scenario regression:** replay recorded scenes (including dynamic obstacle appearance, goal flips, localization jumps) in simulation, and track success rate, deadline-miss rate, path length, and thrash count.
- **Fault injection:** drop sensor messages, delay TF, kill the planner process mid-plan, and verify the safe-stop path triggers.
- **Hardware-in-the-loop:** start at low speed with conservative budgets and loosen only after tail latencies are measured.

#### Metrics

| Metric | Definition |
| --- | --- |
| Deadline-miss rate | Fraction of plan requests exceeding the budget |
| Time to first feasible plan | Latency distribution to the first valid result |
| Plan quality vs. time | Cost of the best-so-far at fixed time checkpoints |
| Replan frequency | Replans per unit time or distance, split by trigger type |
| Plan thrash count | Number of homotopy-class switches per run |
| Switch discontinuity | Max position, velocity, and acceleration jump at plan handoff |
| Stale-plan execution | Time spent executing a plan that is no longer valid |
| Safe-stop activations | Count and cause |
| Minimum clearance | Closest approach to obstacles during execution |

Report success rates with confidence intervals. For $n$ trials with $k$ successes, the Wilson score interval at 95% confidence ($z=1.96$) is

$$\frac{\hat p+\frac{z^2}{2n}\ \pm\ z\sqrt{\frac{\hat p(1-\hat p)}{n}+\frac{z^2}{4n^2}}}{1+\frac{z^2}{n}}$$

Small trial counts cannot distinguish close configurations, so use enough repetitions per scenario before drawing conclusions about parameter changes.

---

### Common Failure Modes

| Symptom | Likely cause | Mitigation |
| --- | --- | --- |
| Jerk or lurch at plan switch | New plan anchored at the current state instead of the predicted switch-time state | Plan from the predicted start; stitch at the committed-prefix end; check velocity continuity |
| Robot oscillates between two routes | No hysteresis; near-equal costs; noisy costmap | Switch margin $\eta$, minimum replan interval, commitment to the current homotopy class |
| Planner returns after the deadline | Deadline checked too coarsely; blocking call inside the planner | Check inside inner loops; use cooperative cancellation; enforce an outer watchdog |
| Plans valid at planning time but in collision at execution | Stale world snapshot; no re-validation before swap | Version the scene; validate immediately before the swap; add a reactive safety layer |
| Replanning storm under sensor noise | Event trigger fires on every small change | Debounce and threshold changes; rate-limit; aggregate costmap updates per cycle |
| First solution always poor | Anytime planner stops at the first solution | Reserve a refinement window; use a minimum-improvement stopping rule instead of "first found" |
| Warm-started optimizer stuck in a bad homotopy class | Seed from the stale previous plan | Periodically re-seed from a global plan; run a cold-start candidate in parallel |
| Memory growth in long runs | Unpruned tree or graph; unbounded caches | Prune after improvements; cap tree size; evict caches by version |
| Tail-latency spikes | Garbage collection, allocation, priority inversion, CPU contention | Preallocate, isolate cores, real-time scheduling for the control loop, monitor p99 |
| Deadlock near obstacles | Purely reactive layer with no global guidance | Keep the global planner active; add recovery behaviors; detect no-progress and escalate |
| Replanning from a stale robot pose | Pose message latency not compensated | Timestamp-aware propagation; use TF at the measurement time |
| Goal flips cause stale results to be executed | Responses not matched to the latest request | Request IDs; cancel on new goal; the plan slot rejects mismatched `replaces_plan_id` |

---

**Example**

A mobile manipulator drives through a corridor with a global planner at 2 Hz, a local MPC at 20 Hz, and a safety guard at 100 Hz. A person steps into the corridor.

1. The perception layer updates the costmap. The trigger monitor sees the remaining global path invalidated within the lookahead horizon and issues an `invalid` trigger (rate limit bypassed).
2. The replan request carries the predicted start state (the end of the 0.3 s committed prefix) and a 60 ms deadline.
3. The anytime planner warm-starts from the previous cost-to-go, returns a feasible detour at 38 ms, and refines until the deadline.
4. The validator checks the detour against the newest costmap snapshot and time-parameterizes it. The new cost is compared with the (now invalid) current plan, so the hysteresis rule accepts it.
5. The plan switcher verifies anchor time and `replaces_plan_id`, then swaps the plan atomically at the committed-prefix end. The local MPC, running on the new reference, steers around the person.
6. If step 3 had missed the deadline, the robot would have continued on the old plan while it remained valid, slowed according to $v_{max}$, and entered safe-stop if the person came within stopping distance.

**Output**

The log below is illustrative, not measured.



```
[trigger]  t=12.403 reason=invalid dev=0.02m remaining_valid_horizon=0.9s
[planner]  request id=482 start=predicted(t+0.30s) deadline=60ms warm_start=on
[planner]  t+38ms first solution cost=14.2 eps=3.0
[planner]  t+60ms deadline: best cost=12.9 eps=1.5 (anytime result returned)
[validate] collision=clear limits=ok retime=6ms scene_version=7731
[switch]   plan 482 replaces 481 anchor=12.703 junction pos_err=0.4mm vel_err=0.003m/s
[monitor]  min_clearance=0.62m replans_last_10s=2 deadline_miss_rate=0.00
```

---

**Conclusion**

Time-constrained planning treats latency as a first-class design variable. The reliable pattern is layered: a slow, anytime, incremental global planner; a faster receding-horizon local planner; and an always-on safety layer that does not depend on either. Within that structure, the details that decide robustness are passing deadlines through the whole pipeline, replanning from the predicted start state, reusing computation only where it remains valid, switching plans atomically at a committed prefix with continuity checks, and applying hysteresis so that replanning does not turn into thrashing. A verified fallback ladder (continue, degrade, safe-stop, escalate) and tail-latency measurement make the system's behavior under overload predictable. Exact APIs, parameter names, executor behavior, and middleware latency vary across ROS 2 distributions, planning libraries, and hardware, so confirm them against the installed versions.

**Related Topics**

- Anytime Repairing A* and Anytime D*
- Informed RRT*, BIT*, and sampling-based optimal planning
- Kinodynamic planning and motion primitives
- Model predictive control and real-time iteration schemes
- Time-optimal path parameterization and online trajectory generation
- Safe-interval and space-time path planning
- Control barrier functions and reactive safety filters
- Behavior trees for recovery and fallback orchestration
- Planning under uncertainty and belief-space replanning
- Real-time Linux, executors, and latency profiling in ROS 2
- Multi-robot replanning and conflict-based search
- Learning-based planning with classical verification layers
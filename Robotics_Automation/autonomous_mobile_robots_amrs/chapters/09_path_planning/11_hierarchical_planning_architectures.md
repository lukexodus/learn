## Hierarchical Planning Architectures


### Overview

A **hierarchical planning architecture** decomposes the motion-planning problem of an Autonomous Mobile Robot (AMR) into **layers**, each operating at a different level of abstraction, spatial scale, time horizon, and update rate. Rather than a single monolithic planner that must simultaneously reason about kilometer-scale routes, meter-scale obstacle avoidance, and millisecond-scale wheel commands, the architecture assigns each concern to a specialized module and connects the modules through well-defined interfaces.

The canonical decomposition for AMRs has three to five layers:

1. **Mission / task planning:** what to do (goals, task sequences, resource constraints).
2. **Global (route/path) planning:** where to go on a large-scale map.
3. **Local (trajectory) planning:** how to move safely through the next few seconds of motion.
4. **Trajectory tracking / control:** how to command actuators to follow the local plan.
5. **Safety / reactive layer:** what overrides everything else (emergency stop, collision avoidance).

Each layer consumes the output of the layer above as a **goal or constraint**, and produces the input for the layer below. Feedback flows upward as **status, failure reports, and world-model updates** that trigger replanning.

**Key Points**

- **Abstraction and time-scale separation:** upper layers plan over long horizons with coarse, slowly changing models; lower layers plan over short horizons with fine, rapidly updated models.
- **Divide and conquer:** decomposing reduces the search space, so the total computation is typically far smaller than solving the full problem at once, at the cost of possible **suboptimality** (the composition of layer-wise optimal solutions is generally not globally optimal).
- **Interfaces matter:** the contract between layers (what a "goal" or "reference path" contains, what a failure signal means) determines robustness.
- **Fault containment and replanning:** failures are handled at the lowest layer that can resolve them; only unresolved failures propagate upward.
- **Standard practice:** widely used navigation stacks implement global planner + local planner/controller + recovery behaviors, coordinated by a behavior tree or state machine, which is a concrete instance of this pattern.

### Motivation

| Challenge | How Hierarchy Helps |
| --- | --- |
| **Scale:** a large facility map has millions of cells | Global planner uses a coarse or topological graph; local planner sees only a small window |
| **Diverse time constants:** route decisions take seconds, obstacle avoidance needs tens of milliseconds | Layers run at separate rates (for example, 0.1 to 1 Hz, 5 to 20 Hz, 50 to 1000 Hz) |
| **Model fidelity vs. tractability:** accurate dynamics are expensive over long horizons | Simple kinematic models globally; detailed dynamic/constraint models only locally |
| **Uncertainty and change:** maps change and sensors are noisy | Fast lower layers absorb disturbances; upper layers replan only when needed |
| **Modularity:** teams and algorithms evolve independently | Swappable components behind stable interfaces |
| **Verification and safety:** monolithic planners are hard to certify | Small, deterministic safety layers can be verified independently |
| **Heterogeneous objectives:** mission goals, comfort, safety, energy | Each layer optimizes the objective appropriate to its scale |

### The Layered Structure

```mermaid
flowchart TD
    A[Mission / Task Planner<br/>task allocation, sequencing, scheduling] -->|next goal + constraints| B[Global Route / Path Planner<br/>graph search on map, roadmap, or lattice]
    B -->|reference path or waypoint corridor| C[Local Trajectory Planner<br/>obstacle avoidance, kinodynamic feasibility]
    C -->|time-parameterized trajectory| D[Trajectory Tracking Controller<br/>PID / pure pursuit / LQR / MPC]
    D -->|wheel / motor commands| E[Actuators and Robot]
    E -->|odometry, pose| F[State Estimation / Localization]
    G[Sensors: LiDAR, cameras, IMU] --> F
    G --> H[Perception: costmaps, obstacle tracking]
    F --> B
    F --> C
    F --> D
    H --> B
    H --> C
    I[Safety / Reactive Layer<br/>emergency stop, speed and separation monitoring] -.overrides.-> D
    G --> I
    C -.failure / no valid trajectory.-> B
    B -.no path / unreachable goal.-> A
    D -.large tracking error.-> C
```

#### Layer 1: Mission and Task Planning

- **Responsibility:** decide *which* goals to pursue and *in what order*; handle task allocation among multiple robots, scheduling, battery/charging management, and precedence or time-window constraints.
- **Typical methods:** finite-state machines, behavior trees, task planners (for example, PDDL-style symbolic planners), multi-goal routing (TSP/VRP solvers), market-based allocation, rule-based schedulers.
- **Time scale:** seconds to hours; updates on task events rather than periodic cycles.
- **Output:** a sequence of navigation goals with constraints (deadline, required heading, speed limit zone, permitted areas).

#### Layer 2: Global Planning

- **Responsibility:** compute a collision-free, cost-efficient route from the current position to the goal using a **static or slowly-changing map**.
- **Typical methods:** A* or Dijkstra on a grid or costmap, roadmap/topological graph search, state-lattice or Hybrid A* for nonholonomic vehicles, D* Lite when the map changes, sampling-based planners for high-dimensional problems.
- **Time scale:** replans on demand or at low frequency (for example, 0.1 to 2 Hz, or on triggers such as a blocked route).
- **Output:** a reference path (sequence of poses), a **corridor** of admissible space around it, or a sequence of waypoints.
- **Model fidelity:** typically 2D geometry with an inflated footprint; ignores fine-grained dynamics.

#### Layer 3: Local Planning

- **Responsibility:** produce a short-horizon, dynamically feasible, collision-free trajectory that follows the global reference while reacting to **sensed** obstacles and dynamic agents.
- **Typical methods:** Dynamic Window Approach (DWA), trajectory rollout, Timed Elastic Band (TEB), Model Predictive Control (MPC) and sampling-based MPC (MPPI), potential-field or Vector Field Histogram (VFH) reactive methods, velocity obstacles for moving agents.
- **Time scale:** 5 to 30 Hz is common [Inference: rates vary by platform and compute budget].
- **Horizon:** roughly 1 to 5 seconds or a few meters ahead of the robot.
- **Output:** a time-parameterized trajectory or a velocity command (linear and angular) sequence.

#### Layer 4: Trajectory Tracking and Low-Level Control

- **Responsibility:** convert the trajectory into actuator commands, correcting for tracking error, slip, and disturbances.
- **Typical methods:** PID, pure pursuit, Stanley controller, LQR, feedback linearization, MPC; wheel-speed controllers and motor current loops beneath.
- **Time scale:** tens to thousands of Hz (outer tracking loop 20 to 100 Hz; motor loops often kHz).
- **Output:** wheel velocities, torques, or steering and throttle commands.

#### Layer 5: Safety and Reactive Layer

- **Responsibility:** guarantee that a minimal set of safety properties holds regardless of planner behavior: stop before contact, enforce speed limits near people, and respect protective fields.
- **Typical methods:** safety-rated LiDAR protective fields, speed-and-separation monitoring, emergency-stop circuits, control barrier function filters, watchdogs and heartbeat monitors.
- **Time scale:** fastest layer; often implemented on separate, certified hardware.
- **Authority:** overrides commands from all upper layers.

### Hierarchy Along Different Axes

Hierarchy is not only "global then local"; several orthogonal decompositions coexist.

| Axis | Upper Level | Lower Level | Example |
| --- | --- | --- | --- |
| **Spatial abstraction** | Coarse regions, topological nodes (rooms, aisles, intersections) | Fine grid cells, metric poses | Route through corridors, then plan within each |
| **Temporal horizon** | Long-term route | Short-term trajectory | Minutes vs. seconds |
| **Model fidelity** | Point robot, kinematic | Full dynamics, footprint, actuator limits | Global A* vs. MPC |
| **Task abstraction** | Symbolic tasks ("deliver pallet to dock 4") | Continuous motion primitives | Task planner → navigation goal |
| **Planning scope** | Fleet-level allocation and traffic management | Single-robot navigation | Fleet manager vs. onboard planner |
| **Decision authority** | Deliberative (planning) | Reactive (immediate response) | Path planner vs. emergency stop |

### Architectural Paradigms

#### Deliberative (Sense–Plan–Act)

Perception builds a world model, a planner computes a full plan, and the plan is executed. Simple conceptually but slow to react and brittle when the model is wrong or the world changes.

#### Reactive (Behavior-Based)

Tight sensor-to-action couplings, layered by priority (the subsumption architecture of Brooks). Fast and robust to change, but lacks lookahead, so it can get trapped (local minima) and struggles with long-horizon goals.

#### Hybrid Deliberative/Reactive (Three-Layer Architecture)

The dominant paradigm for AMRs combines both, commonly described as three layers:

| Layer | Function | Style |
| --- | --- | --- |
| **Planner (deliberative)** | Long-horizon reasoning, task and route planning | Slow, model-based |
| **Sequencer (executive)** | Translates plans into behaviors, monitors execution, handles failures and recovery | Event-driven state machine or behavior tree |
| **Controller/Skills (reactive)** | Real-time control loops and reactive behaviors | Fast, sensor-driven |

The **executive** layer is the glue: it selects which planner or behavior is active, interprets failures, and triggers recovery. Modern navigation frameworks implement this using **behavior trees** that orchestrate global planning, local control, and recovery actions.

### Interfaces Between Layers

Well-defined interfaces determine whether layers cooperate or fight each other.

| Interface | Passed Downward | Passed Upward |
| --- | --- | --- |
| Mission → Global | Goal pose, tolerances, constraints (avoid zones, speed limits, deadline) | Success, failure, estimated time, cost |
| Global → Local | Reference path, corridor, or sequence of waypoints; local goal along the path | Progress, "path blocked", "cannot advance" |
| Local → Control | Trajectory (poses, velocities, accelerations, timestamps) or velocity commands | Tracking error, saturation, infeasibility |
| Any → Safety | (none; safety monitors independently) | Stop/slowdown events, protective-field violations |
| Perception → All | Costmaps, obstacle lists, localization estimate | (none) |

**Design principles for interfaces**

- **Consistent world model:** all planning layers should use the same map, inflation, footprint, and frame conventions; inconsistencies cause the local planner to reject the global path repeatedly.
- **Feasibility contract:** the global path should be feasible for the local planner (curvature within limits, clearance sufficient). Otherwise the local layer oscillates or stalls.
- **Explicit failure semantics:** each layer returns structured statuses (success, failure with reason, timeout, preempted) so that the executive can choose appropriate recovery.
- **Timestamps and frames:** every message carries a timestamp and coordinate frame; stale or mis-framed data is a common source of subtle errors.
- **Rate decoupling:** upper layers must remain valid between their slow updates; the local layer re-anchors the reference to the robot's current pose each cycle.

### Common Hierarchical Configurations

#### Global Planner + Local Planner (Two-Level Navigation)

The most common AMR arrangement.

1. Global planner produces a path on the full costmap.
2. Local planner selects a **local goal** a fixed distance or lookahead time along that path, and generates trajectories on a rolling local costmap.
3. Controller tracks the chosen trajectory.
4. If the robot stalls or the path is invalidated, the executive triggers replanning or recovery.

**Local goal selection** typically projects the robot onto the global path and picks a point at lookahead distance $L_d$; a speed-dependent choice such as

$$L_d = \operatorname{clip}\big(k_L\, v + L_0,\ L_{min},\ L_{max}\big)$$

balances responsiveness (short lookahead) against smoothness (long lookahead). [Inference: the gains depend on robot dynamics and tuning objectives.]

#### Topological + Metric Hierarchy

An upper layer plans over a **topological graph** (nodes: rooms, aisle intersections, docks; edges: traversable connections with costs). A lower layer plans the metric path within or between nodes.

- Search cost drops sharply because the abstract graph has far fewer nodes than the grid.
- The abstract plan may not be optimal, and abstract edge costs must approximate the true metric costs.
- **Hierarchical A* (HPA*)** builds abstract graphs by clustering the grid into blocks with entrance nodes, plans abstractly, then refines each segment.
- **Path refinement:** the metric planner fills in each abstract edge, and the actual cost may differ from the abstract estimate, so the plan may be locally re-optimized (for example, by smoothing).

#### Lane/Roadmap-Based Fleet Architecture

In structured facilities (warehouses, hospitals), a **fleet management system** maintains a roadmap of lanes and a traffic manager reserving lanes or intersections. Each AMR plans on the roadmap (global), and uses an onboard local planner for deviations, with the fleet layer resolving inter-robot conflicts.

| Level | Scope | Responsibilities |
| --- | --- | --- |
| Fleet / traffic manager | All robots | Task assignment, lane reservation, deadlock prevention |
| Route planner | One robot | Shortest lane sequence, respecting reservations |
| Local navigation | One robot | Obstacle avoidance, docking, precise motion |
| Safety | One robot | Protective fields, emergency stop |

#### Behavior-Tree Executive

A **behavior tree** organizes the layers and recovery logic. A simplified navigation tree:



```
Sequence: NavigateToPose
├── ComputePathToPose        (global planner)
└── RecoveryFallback
    ├── FollowPath           (local planner + controller)
    └── RoundRobin: Recovery actions
        ├── ClearLocalCostmap
        ├── Spin
        ├── Wait
        └── BackUp
```

The tree ticks at a fixed rate, re-invokes global planning when needed, and moves through recovery actions when the local layer reports failure. Compared with a flat state machine, behavior trees make it easier to compose, reuse, and reprioritize behaviors, and to add recovery strategies without rewriting transitions.

### Coordination and Replanning Logic

**Replanning triggers** (upward escalation):

| Event | First Responder | Escalation |
| --- | --- | --- |
| Small tracking error | Controller corrects | Local planner regenerates trajectory |
| Local trajectory collides or infeasible | Local planner picks alternate | Request global replan |
| Path blocked for longer than threshold | Global replan with updated costmap | Mission layer picks alternate goal or waits |
| Goal unreachable (no path exists) | Global planner reports failure | Recovery behaviors, then mission-level reassignment |
| Robot stuck (no progress over a window) | Local recovery (rotate, back up) | Global replan, then operator alert |
| Localization loss | Stop or slow; relocalize | Mission suspended until pose recovered |
| Battery low | Mission layer inserts charging task | Preempts current goal |

**Progress monitoring:** a common criterion declares "stuck" when the robot has not moved more than $\epsilon_d$ meters over a window $T_w$, or when the distance-to-goal has not decreased by at least $\epsilon_g$ over $T_w$.

**Preemption:** higher-priority tasks (safety events, new critical missions) can cancel lower-layer activities; interfaces must support cancellation and clean transitions.

**Hysteresis:** avoid rapid switching between plans by requiring a plan to be significantly better (by a margin or persistence time) before replacing the active one; otherwise the robot dithers between two homotopy classes.

### Performance and Optimality Trade-offs

**Suboptimality from decomposition.** Let $J^*$ be the globally optimal cost and $J_{H}$ the cost achieved by the hierarchy. In general $J_H \ge J^*$, because each layer commits to decisions (for example, which corridor to use) using simplified models. Sources of loss:

- **Abstraction error:** abstract edge costs misestimate true metric cost.
- **Commitment:** the global path fixes the homotopy class; the local planner cannot reroute globally.
- **Model mismatch:** global planning ignores dynamics, so the reference may be hard to track.
- **Myopia:** the local planner sees a short horizon and can make locally good but globally poor choices.

**Compensation strategies**

- **Feasibility-aware global planning:** include curvature limits, footprint, and speed-limit costs (lattice or Hybrid A*) so the global path is trackable.
- **Corridor passing:** give the local planner a *corridor* around the global path so it can deviate without leaving the intended homotopy class.
- **Bounded-suboptimality abstractions:** hierarchical methods with provable factor bounds on path length.
- **Periodic global re-optimization** as new information arrives.
- **Cost-to-go heuristics:** use the global planner's distance map as the local planner's terminal cost, so local decisions reflect global progress (this is how many MPC-based local planners avoid local minima).

**Computation allocation.** Hierarchical decomposition reduces the effective search complexity. For a search problem with branching factor $b$ and solution depth $d$, a single-level search costs roughly $O(b^d)$; splitting into $m$ sub-goals of depth $d/m$ each reduces cost toward $O(m \cdot b^{d/m})$ [Inference: an idealized bound that assumes good subgoals and independent subproblems; real savings depend on the quality of the decomposition].

### Multi-Robot Hierarchies

Fleet-scale planning adds layers above single-robot navigation.

| Layer | Method Examples |
| --- | --- |
| Task allocation | Auction-based, Hungarian assignment, VRP solvers |
| Traffic management | Lane/segment reservation, space-time reservation tables |
| Multi-agent path finding | Cooperative A*, Conflict-Based Search, prioritized planning |
| Single-robot navigation | Global + local planning as above |
| Local coordination | Velocity obstacles, ORCA, right-of-way rules at intersections |

**Centralized vs. decentralized:**

- **Centralized** planners have global information and can optimize fleet-level objectives but scale poorly and create a single point of failure.
- **Decentralized** planners scale and degrade gracefully but need communication protocols and can deadlock.
- **Hybrid** approaches centralize strategic decisions (assignment, lane reservations) and decentralize tactical ones (local avoidance).

### Verification, Safety, and Fault Tolerance

- **Independent safety layer:** keep the safety function separate from the planners; a planning bug must not defeat the emergency stop. Safety-rated hardware and certified standards apply to this layer (for example, functional-safety standards for industrial AMRs).
- **Watchdogs and heartbeats:** each layer publishes a heartbeat; missing heartbeats trigger degraded behavior (slow, stop, or hand over).
- **Graceful degradation:** if the local planner fails, fall back to a simpler reactive behavior; if the global planner fails, use the last valid path or stop safely.
- **Runtime monitors:** check invariants at layer boundaries (path continuity, velocity limits, frame consistency, staleness of costmaps).
- **Testing per layer:** unit-test each layer against recorded scenarios; test integration in simulation with injected faults (sensor dropouts, blocked corridors, localization jumps).
- **Determinism and logging:** log layer inputs, outputs, and decisions with timestamps to enable post-hoc diagnosis of oscillations or stalls.

### Example: Minimal Two-Level Planner with Executive Logic

```python
import numpy as np
import heapq

# ---------- Global layer: A* on an occupancy grid ----------
def astar(grid, start, goal):
    rows, cols = grid.shape
    s2 = np.sqrt(2.0)
    moves = [(-1,0,1),(1,0,1),(0,-1,1),(0,1,1),(-1,-1,s2),(-1,1,s2),(1,-1,s2),(1,1,s2)]
    h = lambda a: np.hypot(a[0]-goal[0], a[1]-goal[1])
    g, parent = {start: 0.0}, {start: None}
    heap = [(h(start), start)]
    closed = set()
    while heap:
        _, cur = heapq.heappop(heap)
        if cur in closed: continue
        if cur == goal:
            path = []
            while cur is not None:
                path.append(cur); cur = parent[cur]
            return path[::-1]
        closed.add(cur)
        for dr, dc, w in moves:
            nr, nc = cur[0]+dr, cur[1]+dc
            if 0 <= nr < rows and 0 <= nc < cols and grid[nr, nc] == 0:
                if dr and dc and (grid[cur[0]+dr, cur[1]] or grid[cur[0], cur[1]+dc]):
                    continue
                ng = g[cur] + w
                if ng < g.get((nr, nc), np.inf):
                    g[(nr, nc)] = ng; parent[(nr, nc)] = cur
                    heapq.heappush(heap, (ng + h((nr, nc)), (nr, nc)))
    return None

# ---------- Local layer: pick a lookahead goal and step with obstacle check ----------
def local_goal(path, pos, lookahead=6):
    d = [np.hypot(p[0]-pos[0], p[1]-pos[1]) for p in path]
    i = int(np.argmin(d))
    return path[min(i + lookahead, len(path) - 1)]

def local_step(grid, pos, target):
    """Choose the free 8-neighbor that most reduces distance to the local goal."""
    best, best_d = pos, np.hypot(pos[0]-target[0], pos[1]-target[1])
    for dr in (-1, 0, 1):
        for dc in (-1, 0, 1):
            if dr == 0 and dc == 0: continue
            nr, nc = pos[0]+dr, pos[1]+dc
            if 0 <= nr < grid.shape[0] and 0 <= nc < grid.shape[1] and grid[nr, nc] == 0:
                d = np.hypot(nr-target[0], nc-target[1])
                if d < best_d:
                    best, best_d = (nr, nc), d
    return best

# ---------- Executive: monitors progress, replans, escalates ----------
def navigate(true_grid, start, goal, known_grid, max_steps=400, stuck_window=8):
    pos, path = start, astar(known_grid, start, goal)
    history, replans = [pos], 0
    for _ in range(max_steps):
        if pos == goal: return True, replans, history
        if path is None: return False, replans, history          # goal unreachable (mission-level failure)
        # Sensing: reveal true obstacles in a small radius (updates the known map)
        r0, c0 = pos
        for r in range(max(0, r0-2), min(true_grid.shape[0], r0+3)):
            for c in range(max(0, c0-2), min(true_grid.shape[1], c0+3)):
                if true_grid[r, c] == 1 and known_grid[r, c] == 0:
                    known_grid[r, c] = 1
                    if (r, c) in path:                           # path invalidated: global replan
                        path = astar(known_grid, pos, goal); replans += 1
        if path is None: return False, replans, history
        tgt = local_goal(path, pos)
        nxt = local_step(known_grid, pos, tgt)
        if nxt == pos or (len(history) >= stuck_window and len(set(history[-stuck_window:])) <= 2):
            path = astar(known_grid, pos, goal); replans += 1     # stuck: escalate to global layer
            if path is None: return False, replans, history
            nxt = path[1] if len(path) > 1 else pos
        pos = nxt; history.append(pos)
    return False, replans, history

true_grid = np.zeros((30, 30), int); true_grid[10:20, 15] = 1        # hidden wall
known_grid = np.zeros((30, 30), int)                                 # robot starts with an empty map
ok, replans, hist = navigate(true_grid, (15, 2), (15, 27), known_grid)
print("Reached goal:", ok, "| global replans:", replans, "| steps:", len(hist))
```

**Output** (approximate)



```
Reached goal: True | global replans: 1 | steps: ≈ 33 to 40
```

The robot starts with an empty map, drives toward the goal on the initial global path, discovers the wall through sensing, and the executive triggers a global replan that routes around it. This demonstrates the layered division: the global layer owns routes, the local layer owns short-range stepping, and the executive owns monitoring and escalation. [Unverified: exact step and replan counts, which depend on sensing radius and tie-breaking.]

### Design Guidelines

1. **Choose layers by time scale.** If two functions need different update rates, they belong in different layers.
2. **Keep a single source of truth for the world model.** Share costmaps, footprints, and frame conventions across layers.
3. **Make the global path trackable.** Include kinematic limits and footprint in the global planner, or provide the local planner a corridor rather than a thin path.
4. **Design failure paths first.** Enumerate failure modes at each layer and define the recovery action and escalation policy before tuning nominal behavior.
5. **Use hysteresis and persistence** when switching plans or behaviors, to avoid thrashing.
6. **Bound each layer's computation** with time budgets and anytime algorithms; a layer that misses its deadline should return its best valid result or a clear failure.
7. **Keep safety independent and simple.** Safety logic should not depend on the correctness of the planners above it.
8. **Instrument every interface.** Log commands, statuses, and timing so that layer interactions can be diagnosed.
9. **Test integration, not just components.** Many navigation failures (oscillation, stalls, homotopy flip-flopping) arise from interactions between correct components.
10. **Prefer explicit, typed interfaces** (messages with frames, timestamps, and status codes) over implicit shared state.

### Common Pitfalls

- **Global-local inconsistency:** the global planner uses a different inflation or footprint than the local planner, so the local layer keeps rejecting a path the global layer considers valid.
- **Untrackable global paths:** paths with sharp turns or tight clearances that the local planner cannot follow, causing stalls or oscillation.
- **Local minima in the local layer** (for example, in concave obstacles) without a global replan trigger.
- **Plan thrashing:** replanning every cycle with no hysteresis, causing the robot to flip between routes.
- **Stale data:** using old costmaps or poses across layer boundaries.
- **Unbounded replanning frequency,** starving other computations.
- **Missing or ambiguous failure semantics,** so the executive cannot choose an appropriate recovery.
- **Safety layer dependent on planning software,** losing protection when a planner crashes.
- **Over-fragmented hierarchy,** with too many layers adding latency and interface complexity without benefit.
- **Ignoring the homotopy class** when the local planner deviates, leading it to leave the corridor and reach a dead end.
- **Tuning layers in isolation,** producing individually good but jointly poor behavior.
- **No progress monitor,** so the robot spins indefinitely in a stuck state.

### SVG Illustration: Layered Planning Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 340" width="680" height="340" font-family="sans-serif" font-size="12">
<text x="340" y="18" text-anchor="middle" font-weight="bold">Hierarchical Planning Layers and Rates (svg_diagram)</text>

<rect x="60" y="40" width="360" height="42" rx="6" fill="#d6eaf8" stroke="#2874a6" />
<text x="240" y="59" text-anchor="middle" font-weight="bold">Mission / Task Planner</text>
<text x="240" y="75" text-anchor="middle">goals, sequencing, allocation</text>
<rect x="60" y="96" width="360" height="42" rx="6" fill="#d5f5e3" stroke="#1e8449" />
<text x="240" y="115" text-anchor="middle" font-weight="bold">Global Planner</text>
<text x="240" y="131" text-anchor="middle">route / reference path on map</text>
<rect x="60" y="152" width="360" height="42" rx="6" fill="#fdebd0" stroke="#b9770e" />
<text x="240" y="171" text-anchor="middle" font-weight="bold">Local Planner</text>
<text x="240" y="187" text-anchor="middle">feasible trajectory, obstacle avoidance</text>
<rect x="60" y="208" width="360" height="42" rx="6" fill="#f5eef8" stroke="#7d3c98" />
<text x="240" y="227" text-anchor="middle" font-weight="bold">Tracking Controller</text>
<text x="240" y="243" text-anchor="middle">wheel / motor commands</text>
<rect x="60" y="264" width="360" height="42" rx="6" fill="#fadbd8" stroke="#c0392b" />
<text x="240" y="283" text-anchor="middle" font-weight="bold">Safety / Reactive Layer</text>
<text x="240" y="299" text-anchor="middle">emergency stop, protective fields (overrides)</text>

<g stroke="#444" stroke-width="2" fill="#444">
<line x1="150" y1="82" x2="150" y2="96" /><polygon points="145,93 155,93 150,101" />
<line x1="150" y1="138" x2="150" y2="152" /><polygon points="145,149 155,149 150,157" />
<line x1="150" y1="194" x2="150" y2="208" /><polygon points="145,205 155,205 150,213" />
</g>

<g stroke="#c0392b" stroke-width="2" fill="#c0392b" stroke-dasharray="4,3">
<line x1="330" y1="208" x2="330" y2="194" />
<line x1="330" y1="152" x2="330" y2="138" />
<line x1="330" y1="96" x2="330" y2="82" />
</g>
<text x="340" y="110" fill="#c0392b">failure / replan</text>


<text x="560" y="44" text-anchor="middle" font-weight="bold">Typical rate / horizon</text>

<g font-size="11" fill="#333">

<text x="560" y="66" text-anchor="middle">event-driven / minutes-hours</text>

<text x="560" y="122" text-anchor="middle">~0.1-2 Hz or on trigger / whole route</text>

<text x="560" y="178" text-anchor="middle">~5-30 Hz / 1-5 s ahead</text>

<text x="560" y="234" text-anchor="middle">~20-1000 Hz / instantaneous</text>

<text x="560" y="290" text-anchor="middle">fastest, independent hardware</text>

</g>

<text x="340" y="328" text-anchor="middle">Slower and more abstract at the top; faster and more concrete at the bottom</text>

</svg>

### Comparison of Architectural Choices

| Choice | Advantages | Drawbacks | Suited To |
| --- | --- | --- | --- |
| Monolithic single planner | Globally consistent model; no interface issues | Poor scaling; slow reaction; hard to tune and verify | Small, simple, static problems |
| Two-level (global + local) | Simple, well understood, modular | Global path may be untrackable; homotopy commitment | General indoor and outdoor AMR navigation |
| Three-layer (planner/executive/skills) | Clear fault handling and recovery | More integration effort | Robots with rich task logic |
| Topological + metric | Efficient large-scale routing | Abstraction error; map maintenance | Large facilities, multi-floor buildings |
| Lane/roadmap + fleet manager | Predictable, scalable, easy traffic control | Limited flexibility off the roadmap | Structured warehouses, hospitals |
| Behavior-tree executive | Reusable, composable recovery logic | Tree design and debugging effort | Complex navigation with many fallback behaviors |
| Fully end-to-end learned policy | Minimal hand-engineering | Hard to verify; data-hungry [Inference: generalization varies widely] | Research and constrained domains, often wrapped by a safety layer |

### Conclusion

Hierarchical planning architectures organize AMR autonomy into layers that trade abstraction, horizon, and model fidelity against update rate and computational cost: mission planning decides what to do, global planning decides where to go, local planning decides how to move safely over the next few seconds, tracking control executes the motion, and an independent safety layer guarantees the last line of defense. The decomposition makes large problems tractable, allows heterogeneous algorithms to coexist, and contains failures at the lowest capable layer, but it introduces suboptimality and interface risks such as inconsistent world models, untrackable reference paths, and plan thrashing. Robust systems therefore emphasize consistent shared representations, explicit failure semantics with an executive (state machine or behavior tree) coordinating recovery, corridor-based or cost-to-go coupling between global and local layers, hysteresis in plan switching, and a simple, independent safety layer, all validated through integrated testing rather than component tests alone.

### Related Topics

- Behavior trees and finite-state machines for navigation executives
- Three-layer architectures and subsumption architecture
- Hierarchical A* (HPA*), topological maps, and abstraction refinement
- Local planners: Dynamic Window Approach, Timed Elastic Band, MPC, and MPPI
- Trajectory optimization and time parameterization
- Recovery behaviors and progress/stuck detection
- Costmap layering and shared world-model consistency
- Fleet management, lane reservation, and traffic control
- Multi-agent path finding: Cooperative A*, Conflict-Based Search
- Task and motion planning (TAMP) and symbolic task planners
- Safety architectures: safety-rated sensors, speed-and-separation monitoring, control barrier functions
- Navigation framework plugin architectures and lifecycle management (for example, Nav2)
- Hierarchical reinforcement learning and learned local planners with classical safety wrappers
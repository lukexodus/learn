## Dynamic Replanning

### Overview

Dynamic replanning refers to the algorithms and architectures that allow a robot to efficiently update or regenerate its motion plan in response to changes in the environment (newly detected obstacles, moving objects, or modified cost information) without recomputing a full plan from scratch each time. Since real-world environments are rarely perfectly known or static, dynamic replanning is essential for robots that must react to unexpected changes while retaining as much of the computational investment in the prior plan as possible, distinguishing it from simple repeated invocation of a static planner.

**Key Points**

- Full replanning (re-running a static planner such as A* or RRT from the current state each time a change is detected) is always a valid fallback, but is often computationally wasteful when only a small portion of the environment or plan is actually affected by a given change.
- Incremental replanning algorithms exploit the similarity between the old and new problem instances, repairing only the portions of the search that are actually invalidated by the detected change.
- Dynamic replanning operates at multiple levels of a typical navigation stack: global replanning (updating the overall route when the map changes) and local replanning/reactive avoidance (handling immediate, sensor-detected discrepancies, as covered under obstacle avoidance strategies).

### When Replanning Is Triggered

**Key Points**

- **New or removed obstacles**: sensor data reveals an obstacle not present in the prior map (or that a previously mapped obstacle is no longer present), invalidating some or all edges of the existing plan.
- **Moving obstacles**: dynamic objects (other robots, vehicles, pedestrians) whose position changes over time require either continuous local reactive avoidance or periodic replanning if their motion invalidates the current global route.
- **Cost/traversability changes**: even without a physical obstacle, changes in traversal cost (e.g., a corridor becoming congested, a road segment closed) can trigger replanning to find a lower-cost alternative route.
- **Goal changes**: a new or updated goal state requires replanning regardless of environment changes, though this is typically treated as a fresh planning query rather than an incremental repair (since goal-dependent heuristic and search structures are usually goal-specific).
- **Execution deviation**: if the robot's actual trajectory deviates substantially from the planned path (e.g., due to control error or an evasive maneuver), replanning from the current actual state may be required even without any detected environment change.

### D* and D* Lite

D* (Dynamic A*) and its widely-used successor D* Lite are incremental search algorithms specifically designed for repeated replanning queries where the environment changes between queries but the goal remains fixed — a common scenario in mobile robot navigation, where the robot incrementally discovers its environment while moving toward a persistent goal.

**Core Idea**

Rather than treating each replanning event as an independent A* search, D* Lite maintains the search results (cost estimates) from the previous search and propagates only the changes needed to correct estimates affected by newly detected edge-cost changes, reusing all unaffected portions of the prior search.

**Key Mechanism: Backward Search from the Goal**

D* Lite searches backward, from the goal toward the robot's current position, computing for each node an estimate of the cost-to-goal rather than cost-from-start. This is a deliberate design choice: since the goal is fixed across replanning queries while the robot's start position changes as it moves, backward search allows the majority of the cost-to-goal estimates to remain valid and reusable as the robot progresses, whereas a forward search's cost-from-start values would need to be recomputed for the entire searched region after every robot movement.

**Algorithm Outline (Conceptual)**

1. Compute an initial backward search from the goal, establishing cost-to-goal estimates ($g$-values and consistency-tracking $rhs$-values) for relevant nodes.
2. As the robot moves and/or the environment changes (edge costs updated based on new sensor data), identify the specific nodes whose cost estimates are now inconsistent due to the change.
3. Propagate the update only through the affected region of the search graph (via a priority queue ordered by a key function combining cost estimates and heuristic values), rather than re-searching the entire graph.
4. Extract the updated shortest path from the robot's current position to the goal using the repaired cost-to-goal estimates.

```mermaid
flowchart TD
    A[Initial backward search<br/>from goal, establish g-values] --> B[Robot executes<br/>along current best path]
    B --> C[New sensor data:<br/>obstacle detected/cleared]
    C --> D{Does this change<br/>affect any edge costs<br/>on current path region?}
    D -- No --> B
    D -- Yes --> E[Mark affected nodes<br/>inconsistent]
    E --> F[Incrementally propagate<br/>updates via priority queue]
    F --> G[Extract repaired path<br/>from current position to goal]
    G --> B
```

**Key Points**

- D* Lite provides substantial computational savings over full replanning when environment changes are localized (affecting only a small region relative to the full map), since only the affected portion of the search is repaired.
- Retains the completeness and optimality guarantees of the underlying graph search (equivalent in solution quality to re-running A* from scratch), while typically requiring far fewer node expansions per replanning event in practice.
- [Unverified] The actual computational savings versus full replanning is highly dependent on the size and locality of environment changes relative to total map/graph size; a very large or globally-distributed change can, in the worst case, require propagating updates through most of the graph, approaching the cost of a full re-search.
- Widely used as the global replanning layer in mobile robot navigation stacks, typically paired with a local reactive obstacle avoidance layer (DWA, TEB, or similar) that handles very short-term, high-frequency discrepancies without invoking a full D* Lite update each cycle.

### Anytime Replanning: ARA* and Anytime D*

**Anytime Repairing A* (ARA*)**

Produces a suboptimal but valid solution quickly, then continues to improve (repair) that solution toward optimality as additional computation time is available, using a weighted heuristic ($f = g + \epsilon h$, as in weighted A*) that is progressively decreased across iterations to trade off initial speed against eventual solution quality.

**Anytime D***

Combines the anytime property of ARA* with the incremental replanning capability of D* Lite, providing both a fast initial (possibly suboptimal) solution and efficient incremental repair as the environment changes — particularly valuable in time-critical robotics applications where some solution must be available immediately but is subsequently refined given the deadline permits.

**Key Points**

- Anytime approaches directly address the practical tension between computational time budget (bounded by the robot's required reaction time) and solution quality (favoring more thorough search), a persistent constraint in real-time robotic replanning.
- The suboptimality bound provided by the weighted heuristic gives a quantifiable guarantee (the solution is provably no worse than $\epsilon$ times optimal) even when the search is interrupted before full convergence, which is a meaningful property for safety-relevant deployment.

### Lifelong Planning A* (LPA*)

Lifelong Planning A* (LPA*) is the incremental-search predecessor and close relative to D* Lite, designed for the case where the start remains fixed but edge costs in the graph change repeatedly (as opposed to D* Lite's focus on a moving start with fixed goal, achieved through its backward-search formulation).

**Key Points**

- LPA* is conceptually a generalization of A* to the incremental-replanning setting, forming the algorithmic basis from which D* Lite was subsequently derived (D* Lite essentially "flips" the LPA* formulation into a backward search to better suit the mobile-robot use case of a moving start position).
- Provides the same underlying incremental repair mechanism (consistency-based propagation via $g$ and $rhs$ values) as D* Lite, but is typically discussed as the more general incremental-search building block, with D* Lite as its robotics-navigation-specialized application.

### Replanning in Sampling-Based Planners

**RRT* with Dynamic Obstacles**

Standard RRT* assumes a static environment during tree construction; when obstacles change, portions of the existing tree may become invalid (edges now passing through a newly detected obstacle) or, conversely, previously blocked regions may become available. Variants such as **RRT*X** and related dynamic-RRT extensions incrementally repair the tree — removing invalidated edges/subtrees and propagating cost updates through the rewiring mechanism — rather than discarding and rebuilding the entire tree from scratch.

**Key Points**

- Incremental sampling-based replanning is considerably more complex than incremental graph search (D* Lite), since a change can invalidate arbitrary large subtrees rooted at any point in the tree, requiring careful bookkeeping of which nodes/edges are affected by a given obstacle change and efficient rewiring propagation similar in spirit to RRT*'s own rewiring step.
- [Inference] These incremental sampling-based approaches are generally more applicable to high-dimensional configuration spaces (manipulators, complex kinodynamic systems) where the fixed-lattice/grid assumption underlying D* Lite-style graph search would itself be impractical, mirroring the same tradeoffs between grid-search and sampling-based methods seen in the static path planning setting.

### Local Replanning and the Global/Local Planner Split

In practice, most deployed navigation systems combine a global incremental replanner (D* Lite or similar, operating on a coarser map and lower frequency) with a local reactive replanning/avoidance layer (DWA, TEB, or short-horizon MPC, operating on live sensor data at high frequency), as introduced under obstacle avoidance strategies.

```mermaid
flowchart TD
    A[Global Map<br/>periodically updated] --> B[Global Incremental Replanner<br/>D* Lite]
    B --> C[Global Path<br/>waypoints/route]
    C --> D[Local Reactive Layer<br/>DWA / TEB / short-horizon MPC]
    E[Live Sensor Data<br/>high-frequency] --> D
    D --> F[Immediate Motion Command]
    D -- persistent local blockage --> B
```

**Key Points**

- This layered architecture allows the computationally cheaper local layer to absorb the vast majority of minor, high-frequency discrepancies (e.g., a person briefly crossing the path) without invoking the more expensive global replanner.
- The global replanner is typically only re-invoked when the local layer detects a persistent or substantial blockage (e.g., repeated failure to make progress, as discussed under obstacle avoidance strategies' local-minima handling) that cannot be resolved through local deviation alone.
- [Inference] The specific threshold or trigger condition for escalating from local to global replanning (e.g., a timeout on stalled local progress, a minimum detected obstacle size) is generally application- and platform-specific, tuned according to the acceptable balance between unnecessary global replanning overhead and responsiveness to genuinely blocked routes.

### Replanning Frequency and Computational Budgeting

**Key Points**

- **Event-triggered replanning**: a global replan is invoked only when a relevant environment change is detected (e.g., a new obstacle within a certain distance of the current planned path), minimizing unnecessary computation.
- **Periodic replanning**: a global replan is invoked at a fixed time interval regardless of detected changes, simpler to implement and reason about but potentially wasteful (replanning when nothing has changed) or insufficiently responsive (missing a change between periodic intervals) depending on the chosen interval.
- **Receding-horizon replanning** (as in MPC, see trajectory optimization): replanning is inherently continuous, re-solving a short-horizon problem at every control cycle rather than treating replanning as a discrete, separately-triggered event — blurring the line between "trajectory execution" and "replanning" entirely.
- Computational budget allocation (how much time/compute is available for a given replanning event) is a key systems-engineering consideration, particularly for anytime algorithms (ARA*, Anytime D*) where solution quality is directly traded against available time.

### Comparative Summary

| Approach | Handles | Reuses Prior Search | Typical Use Layer |
| --- | --- | --- | --- |
| Full Replanning (re-run A*/RRT) | Any change | No | Fallback; small/simple maps |
| D* Lite | Fixed goal, moving start, changing edge costs | Yes (incremental repair) | Global path replanning |
| LPA* | Fixed start, changing edge costs | Yes (incremental repair) | General incremental search building block |
| ARA* / Anytime D* | Time-budget-constrained replanning | Yes (D* Lite basis) + anytime refinement | Time-critical global replanning |
| RRT*X / Dynamic RRT* variants | High-DOF, sampling-based, dynamic obstacles | Partial (tree repair) | Manipulator/high-DOF replanning |
| DWA / TEB / short-horizon MPC | High-frequency local discrepancies | N/A (continuous local re-solve) | Local reactive layer |

### Practical Applications

**Key Points**

- **Mobile service robots in semi-dynamic indoor environments**: D* Lite is standard for global path replanning as the robot's occupancy grid map is updated with newly sensed obstacles, paired with a DWA or TEB local layer for immediate reactive avoidance.
- **Autonomous vehicles**: a combination of periodic and event-triggered global route replanning (accounting for road closures, traffic) with continuous receding-horizon local trajectory replanning (NMPC) for moment-to-moment obstacle and traffic interaction.
- **Manipulator arms in dynamic workspaces**: dynamic RRT* variants or receding-horizon trajectory optimization (short-horizon CHOMP/TrajOpt-style re-solves) handle a moving human collaborator or shifting obstacles without full re-planning from scratch at every detected change.
- **Search and rescue / exploration robots**: D* Lite-style incremental replanning is particularly well suited to frontier-based exploration, where the map (and thus the planning graph) is continuously and incrementally extended as previously unknown regions are discovered.

**Example**

A mobile robot navigating a hospital corridor uses D* Lite for global path replanning against an occupancy grid map that is updated in real time from LiDAR data. While following its planned route, the robot detects an obstacle (a cleaning cart) blocking a corridor segment that was previously marked free; this localized change is passed to the D* Lite planner, which propagates the cost update through only the affected region of the search graph and efficiently produces a repaired path around the obstruction, without re-searching the majority of the previously-computed cost-to-goal values elsewhere in the building. Simultaneously, a local DWA layer handles the robot's immediate, high-frequency steering adjustments as it passes people in the corridor, only escalating to a global D* Lite replan if a blockage proves persistent enough that local avoidance alone cannot maintain progress.

**Next Steps / Related Topics**

- Path planning algorithms (A*, RRT, PRM) as the static-planning foundation extended by incremental replanning
- Obstacle avoidance strategies and the local/global navigation layer split
- Trajectory optimization and receding-horizon Model Predictive Control
- SLAM and localization, providing the updated map/state information that triggers replanning
- Multi-robot coordination in dynamic, shared environments
- Occupancy grid mapping and real-time map update strategies
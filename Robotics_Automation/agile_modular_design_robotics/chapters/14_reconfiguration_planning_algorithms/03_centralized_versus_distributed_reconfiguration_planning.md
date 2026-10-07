## Centralized versus Distributed Reconfiguration Planning


### Overview

Reconfiguration planning for modular robots—the process of computing a sequence of module-level actions (detach, move, attach, reorient) that transforms an initial configuration into a goal configuration—can be computed with two fundamentally different control architectures: a **centralized** planner that has global state knowledge and issues a complete action plan, or a **distributed** scheme where each module (or local cluster of modules) makes decisions from local information and the global reconfiguration emerges from local interaction and message passing. The configuration itself is commonly represented as an attributed graph (modules as vertices, physical docking connections as edges); centralized and distributed approaches differ in *who computes over that graph* and *how much of it any single computing agent can see*.

**Key Points**

- Centralized planning has full-graph visibility and can compute globally optimal or near-optimal plans; it does not scale well and creates a single point of failure
- Distributed planning uses local graph neighborhoods and message passing; it scales and tolerates faults but yields locally-greedy, generally suboptimal plans
- Hybrid/hierarchical schemes (centralized macro-planning, distributed micro-execution) are the dominant practical pattern in real systems
- The choice affects completeness, optimality, communication overhead, fault tolerance, and real-time responsiveness

### Centralized Reconfiguration Planning

**Architecture**

A single planning agent (an onboard "leader" module, or an off-board computer) holds the full configuration graph $G_{current} = (V, E, \phi, \psi)$ and the goal graph $G_{goal}$, and computes an entire action sequence $G_0 \rightarrow G_1 \rightarrow \dots \rightarrow G_k$ before or during execution, then dispatches commands to individual modules.

```mermaid
graph TD
    C["Central Planner (svg_diagram)"] -->|command| M1["Module 1"]
    C -->|command| M2["Module 2"]
    C -->|command| M3["Module 3"]
    C -->|command| M4["Module 4"]
    M1 -.status.-> C
    M2 -.status.-> C
    M3 -.status.-> C
    M4 -.status.-> C
```

**Algorithmic Approaches**

- **Graph-search planners**: A*, breadth-first search, or best-first search over the space of configuration graphs, using graph edit distance or degree-sequence mismatch as a heuristic
- **Integer/constraint programming**: Formulating module assignment and move ordering as a mixed-integer program subject to connectivity and collision constraints
- **Sequential module-move planners**: Algorithms such as those used in sliding-cube-model lattice systems compute a full ordered move list centrally, verifying at each step that the intermediate graph remains connected and collision-free

**Strengths**

- Can guarantee completeness (a plan will be found if one exists, for decidable subclasses of the problem) and, with sufficient search budget, near-optimal plans (minimum number of module moves, minimum makespan)
- Global visibility allows resolving move-ordering conflicts and deadlocks explicitly, since the planner can simulate the entire sequence before committing
- Simpler to verify and debug offline; the entire plan graph is available for formal or simulation-based validation before deployment

**Weaknesses**

- Computational cost scales poorly with module count $n$; graph search over configuration space is generally NP-hard, so centralized planners become intractable for large $n$ (commonly cited practical limits are in the tens to low hundreds of modules, depending on connector model and heuristic quality) [Inference: exact scalability limits are implementation- and hardware-dependent]
- Single point of failure: loss of the central computer or its communication link to modules halts reconfiguration
- Requires a communication channel from the central planner to every module, which may not exist or may be bandwidth-limited in real hardware (module-to-module local links only)
- Poor responsiveness to unexpected physical events (a failed dock, a jammed module) unless the planner replans, which is expensive

### Distributed Reconfiguration Planning

**Architecture**

Each module runs an identical local controller and knows only its own state and the state of its immediate neighbors in the configuration graph (its 1-hop or bounded-hop neighborhood). Global goal information may be fully known to every module (a shared goal graph broadcast in advance) or only partially known (each module knows its own target role). Reconfiguration emerges from repeated local rule application, analogous to cellular automata or swarm coordination rules.

```mermaid
graph TD
    M1["Module 1 (svg_diagram)"] <-->|local msg| M2["Module 2"]
    M2 <-->|local msg| M3["Module 3"]
    M3 <-->|local msg| M4["Module 4"]
    M1 -->|local decision| A1["move/attach/detach"]
    M2 -->|local decision| A2["move/attach/detach"]
    M3 -->|local decision| A3["move/attach/detach"]
    M4 -->|local decision| A4["move/attach/detach"]
```

**Algorithmic Approaches**

- **Rule-based/cellular-automaton controllers**: Each module applies a local rule based on the state of its neighbors (e.g., "if a lattice cell toward the goal region is empty and reachable, move into it"), inspired by stochastic or deterministic self-assembly rules
- **Gradient/potential-field methods**: Modules compute a scalar potential (distance-to-goal field) propagated hop-by-hop through the local graph and move to decrease their own potential, similar to gradient descent executed locally
- **Market-based / auction approaches**: Modules bid for target positions in the goal configuration using only locally available cost estimates, with winners committing to move
- **Consensus-based role assignment**: Modules negotiate via local message passing to agree on which physical module will occupy which goal-graph vertex, avoiding a central assignment step

**Strengths**

- Scales far better with module count since per-module computation and communication remain bounded regardless of $n$
- Naturally fault-tolerant: loss of a subset of modules does not halt the entire system, since no single agent holds indispensable global state
- Matches the physical communication constraints of many real modular robot platforms, where modules can only communicate through direct physical docking connections (local graph edges), not through an all-to-all channel

**Weaknesses**

- Generally produces suboptimal plans (more moves, longer makespan) since decisions are locally greedy and can lead to deadlocks, livelocks, or unreachable configurations that a centralized planner would have avoided
- Completeness is harder to guarantee; some distributed rule sets are only provably complete for restricted configuration classes (e.g., certain lattice topologies) [Unverified: completeness guarantees are rule-set-specific and must be checked against the published proof for that algorithm, not assumed generally]
- Harder to debug and formally verify, since correctness is an emergent property of many concurrent local interactions rather than a single computed trace
- Symmetric configurations can cause modules to make conflicting simultaneous decisions absent tie-breaking mechanisms (e.g., unique module IDs used as a tiebreaker)

### Comparative Table

| Dimension | Centralized | Distributed |
| --- | --- | --- |
| Global state visibility | Full | Local (bounded-hop) |
| Optimality | Near-optimal achievable | Generally suboptimal |
| Completeness | Provable for decidable subclasses | Rule-set-dependent |
| Scalability ($n$ modules) | Poor (search space grows combinatorially) | Good (bounded per-module cost) |
| Fault tolerance | Low (single point of failure) | High |
| Communication requirement | All-to-central channel | Neighbor-to-neighbor only |
| Real-time responsiveness to faults | Low (requires replanning) | High (local adaptation) |
| Implementation/verification complexity | Lower (single trace to verify) | Higher (emergent correctness) |

### Hybrid and Hierarchical Approaches

Most practical modular robot systems combine both paradigms rather than choosing one exclusively:

- **Hierarchical decomposition**: A central planner computes a coarse, high-level macro-plan over clusters or "meta-modules" (grouped subsets of modules treated as single planning units), while distributed controllers handle fine-grained execution within each cluster
- **Centralized planning, distributed execution**: A global plan is computed offline centrally, then decomposed into local action sequences dispatched to modules, which execute with local sensing/feedback and handle minor deviations without recontacting the central planner
- **Leader election with rotating centralization**: Distributed systems dynamically elect a temporary local leader (e.g., via a consensus/election protocol) to centrally coordinate a sub-region of the configuration graph, bounding the "centralized" scope to a manageable subgraph size

```mermaid
graph TD
    G["Global Goal Graph (svg_diagram)"] --> CP["Central Macro-Planner"]
    CP -->|cluster plan A| L1["Local Leader: Cluster A"]
    CP -->|cluster plan B| L2["Local Leader: Cluster B"]
    L1 --> D1["Module"] & D2["Module"]
    L2 --> D3["Module"] & D4["Module"]
```

### Worked Example

Consider reconfiguring a 12-module lattice robot from a flat 3x4 slab into a 2x2x3 tower.

- **Centralized approach**: A single planner enumerates the full $12$-vertex graph and goal graph, computes graph edit distance as a lower bound, and searches for an ordered move sequence respecting connectivity-preservation at every intermediate step (no module may become disconnected from the main body mid-plan). This yields a near-minimal move count but requires evaluating a combinatorial search space that grows sharply with $n$; runtime is dominated by the search, not the execution.
- **Distributed approach**: Each module computes a local potential field value based on Manhattan distance to its nearest unfilled goal-graph position, exchanges this value with lattice-adjacent neighbors, and moves along the local gradient when its target cell is free and reachable. This produces a working reconfiguration with no combinatorial search step, but the flat-to-tower move count is typically higher than the centralized optimum since modules can locally interfere (two modules both moving toward the same base cell), requiring collision-avoidance backoff behavior.

### Complexity and Theoretical Notes

- Centralized reconfiguration planning for the general sliding-cube or similar lattice motion model is NP-hard for finding a minimum-move-count plan; polynomial-time algorithms exist only for restricted subclasses (e.g., certain simply-connected shape transformations)
- Distributed algorithms typically trade a guarantee of *optimality* for a guarantee of *eventual completion* under specific structural assumptions (e.g., simply-connected initial and goal shapes, absence of "island" disconnections), and these assumptions must hold for the completeness proof to apply
- Communication complexity is a standard metric for comparing the two paradigms: centralized planning requires $O(n)$ messages to gather global state plus $O(n)$ to dispatch a plan, while distributed schemes bound message complexity per module to its degree, giving $O(|E|)$ total local messages per synchronization round, repeated over multiple rounds until convergence

### Next Steps

- Configuration-space search heuristics (graph edit distance, degree-sequence lower bounds)
- Gradient/potential-field self-reconfiguration algorithms
- Leader election and consensus protocols in modular robot swarms
- Deadlock and livelock avoidance in local rule-based reconfiguration
- Meta-module abstraction for hierarchical planning
- Fault-tolerant reconfiguration under module loss or communication failure
- Formal verification methods for emergent distributed robot behavior
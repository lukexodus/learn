## Locomotion Strategies via Sequential Reconfiguration

### Overview

Sequential reconfiguration locomotion is a mode of movement in which a modular robot advances not by conventional continuous limb or wheel motion, but by repeatedly changing its own module connectivity graph—detaching, translocating, and reattaching individual modules or subassemblies in a specific order so that the net effect of the sequence is a directed shift of the whole structure's position or shape. This is the defining locomotion mechanism for lattice-type and chain-type self-reconfigurable modular robots, and it treats locomotion itself as a special case of the general reconfiguration planning problem, where the goal graph $G_{goal}$ is an isomorphic (or congruent) copy of $G_{current}$ translated by one lattice step, rather than a structurally distinct target shape.

**Key Points**

- Locomotion gait = a cyclic, repeatable sequence of local reconfiguration actions (detach → move → attach)
- The goal graph for a locomotion step is structurally identical to the start graph, only spatially translated
- Gait design must preserve global connectivity at every intermediate step (no free-floating module unless the system supports disconnected mobile units)
- Distributed local-rule execution is common for locomotion gaits because the same rule can be applied repeatedly at every module without global replanning

### Relationship to General Reconfiguration Planning

General reconfiguration planning searches for a sequence $G_0 \rightarrow G_1 \rightarrow \dots \rightarrow G_k$ transforming an arbitrary start shape into an arbitrary goal shape (this concept, "reconfiguration as graph transformation," refers to representing module connectivity as a graph and casting shape changes as edge/vertex edit operations). Locomotion via sequential reconfiguration is the special case where:

$$G_{goal} \cong G_0 + \Delta$$

where $\Delta$ is a fixed translation vector (or rotation) applied to every module's lattice position, and $\cong$ denotes graph isomorphism with matching attributes. Because the goal shape is congruent to the start shape, locomotion gaits are typically precomputed once as a reusable motion primitive and then applied repeatedly, rather than replanned from scratch at every step—this is the key practical distinction from general-purpose shape reconfiguration planning.

### Core Locomotion Mechanisms

**Rolling/Tumbling Reconfiguration**

A subset of modules (often a single module or a small group at the leading edge) detaches from its current lattice face and reattaches to an adjacent face in the direction of travel, causing the overall structure to "tumble" or "roll" forward one lattice unit per cycle. This is common in chain-type and lattice-type systems such as those inspired by M-TRAN and CKBot-class hardware. [Inference: exact mechanics vary significantly by specific hardware generation and connector geometry.]

```mermaid
graph LR
    S1["Step 0: Base config (svg_diagram)"] -->|detach trailing module| S2["Step 1: Module free"]
    S2 -->|actuate/rotate over| S3["Step 2: Module repositioned"]
    S3 -->|attach leading face| S4["Step 3: Config shifted +1"]
```

**Inchworm/Caterpillar Gait**

For chain-type modular robots (serial connectivity graph, a path graph rather than a lattice mesh), locomotion is achieved by sequentially detaching and reattaching end modules or by propagating a "wave" of joint-angle changes along the chain, alternating anchor points so the chain's overall centroid advances. This closely parallels caterpillar or inchworm biological locomotion and can be implemented either as continuous joint actuation (not strictly reconfiguration) or as discrete detach-reattach cycles (true reconfiguration-based locomotion) depending on the connector type.

**Metamodule/Group Translocation**

Rather than moving one module at a time, a cluster of modules (a "metamodule") is treated as a single translocating unit: the whole cluster detaches its trailing connections, and modules within the cluster act in a coordinated local sequence to relocate the cluster as a rigid or semi-rigid block. This reduces the number of discrete reconfiguration steps compared to single-module locomotion, at the cost of requiring tighter synchronization among cluster members.

**Sliding-Cube Model Locomotion**

In the widely-used sliding-cube abstraction for lattice modular robots, a module may move in one discrete step to any lattice-adjacent empty cell provided it maintains at least one point of contact with the existing structure throughout the transition (to avoid free-floating disconnection) and the destination cell is unoccupied and reachable without collision. Locomotion gaits under this model are typically expressed as an ordered list of single-module sliding-cube moves that collectively shift the aggregate structure. [Unverified: the precise contact-maintenance rule (edge-contact vs. face-contact requirement) is model-specific and must be checked against the specific sliding-cube variant referenced by a given planner or paper.]

### Gait as a Reconfiguration Graph Cycle

A locomotion gait can be formally described as a cyclic sequence of graph states:

$$G_0 \rightarrow G_1 \rightarrow \dots \rightarrow G_m \cong G_0 + \Delta$$

where $G_m$ is graph-isomorphic to $G_0$ (identical module connectivity, identical vertex/edge labels) but spatially translated by $\Delta$. Because $G_m \cong G_0$ structurally, the same $m$-step action sequence can be reapplied to $G_m$ to produce $G_{2m} \cong G_0 + 2\Delta$, and so on—this is what makes the sequence a reusable "gait" rather than a one-off plan. Gait period $m$ (number of reconfiguration steps per translation $\Delta$) and gait displacement $|\Delta|$ per period are the two primary performance metrics used to compare locomotion strategies.

### Worked Example: Single-Module Tumbling Gait (2D Lattice)

Consider a 3-module L-shaped structure in a 2D square lattice, translocating one cell to the right per gait cycle.



```
Step 0 (start):        Step 1 (detach M3):     Step 2 (M3 relocates):   Step 3 (attach, shifted):
. M1                   . M1                    . M1                     . . M1
. M2 M3                . M2  .                 . M2  .                  . M2 M3
                        (M3 free-floating        (M3 moves over M2,       (structure now +1 in x,
                         but still attached        maintains contact       isomorphic to Step 0)
                         at one face)               via top of M2)
```

- $G_0$: $V=\{M1,M2,M3\}$, $E=\{(M1,M2),(M2,M3)\}$
- $G_1$: edge $(M2,M3)$ deleted → $E=\{(M1,M2)\}$ (M3 retains single-point contact via a different face, per the sliding-cube contact rule)
- $G_2$: M3's lattice coordinate updates; graph edges unchanged from $G_1$ during transit
- $G_3$: edge $(M2,M3)$ reinserted at the new relative position → $E=\{(M1,M2),(M2,M3)\}$, and $G_3 \cong G_0$ with all lattice coordinates shifted by $\Delta = (+1, 0)$

This four-step cycle ($m=4$) is then repeated to continue translation.

### Centralized vs. Distributed Gait Execution

Locomotion gaits are executed under the same centralized/distributed spectrum as general reconfiguration (a distinction covered by "centralized versus distributed reconfiguration planning," referring to whether a single planner holds full configuration knowledge versus each module acting on local neighbor information only):

- **Centralized gait dispatch**: A controller computes the full gait cycle once offline (often via search or hand-design) and broadcasts a synchronized command sequence to all participating modules every cycle
- **Distributed gait execution**: Each module applies an identical local rule ("if I am the trailing module and my leading neighbor is stationary, detach and reattach one cell forward") without a central coordinator recomputing the sequence at runtime; this is the more common pattern for locomotion specifically, since the gait is periodic and can be baked into each module's local finite-state controller in advance

### Constraints and Practical Considerations

- **Connectivity preservation**: At every intermediate graph state, the structure must remain connected (or, for cluster-flow models, may permit temporary controlled fragmentation with rejoining guaranteed by the gait design)
- **Collision-free transit**: The physical path a translocating module takes between lattice cells must not intersect other modules; this is a geometric feasibility check layered on top of the abstract graph edit operation
- **Actuation limits**: Real connector hardware constrains how quickly detach/reattach cycles can occur and how much torque is available to swing a module between faces, which bounds achievable gait frequency and thus locomotion speed independent of the graph-level plan
- **Terrain and friction assumptions**: Sequential reconfiguration locomotion analyses commonly assume a rigid, obstacle-free lattice or surface; deviations (uneven terrain, slippage) require gait adaptation or sensing feedback not captured by the abstract graph model [Speculation: real-world terrain robustness of a given gait design is an empirical hardware question rather than a graph-theoretic guarantee]

### Performance Metrics

| Metric | Definition |
| --- | --- |
| Gait period ($m$) | Number of discrete reconfiguration steps per translation cycle |
| Displacement per cycle ($\Delta$) | Net lattice-unit translation achieved per gait period |
| Effective speed | $\|\Delta\| / (m \times t_{step})$, where $t_{step}$ is per-step actuation time |
| Module utilization | Fraction of modules actively participating in each gait step versus stationary/anchoring |
| Connectivity margin | Minimum number of contact points maintained during the riskiest intermediate step |

### Related Topics

- Sliding-cube and cluster-flow motion models for lattice robots
- Gait synthesis via search versus hand-designed local rules
- Meta-module abstraction for coordinated group locomotion
- Terrain-adaptive and sensor-feedback reconfiguration control
- Comparison of chain-type versus lattice-type locomotion architectures
- Energy and actuation-cycle cost models for reconfiguration-based motion
- Graph isomorphism detection for gait-cycle verification
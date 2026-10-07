## Collaborative Assembly Sequencing


### Overview

Collaborative assembly sequencing determines the specific order in which individual assembly operations are performed across a human-robot team, subject to the geometric and mechanical precedence constraints inherent to the product being assembled. This item narrows the general task allocation and scheduling concepts covered earlier in this chapter to the assembly domain specifically, where precedence constraints are not merely organizational preferences but are frequently hard physical requirements — a fastener cannot be installed before its mating hole is drilled, a sub-assembly cannot be attached before its own components are joined. Collaborative assembly sequencing sits at the intersection of classical assembly sequence planning (a mature field in manufacturing engineering) and the human-robot allocation and scheduling techniques introduced elsewhere in this chapter.

### Assembly Precedence Constraints

The foundation of any assembly sequence is the precedence graph, capturing which operations must complete before others can begin, typically derived from geometric feasibility (a part cannot be inserted if it is blocked by another not-yet-removed/positioned part) and mechanical/functional requirements (a fastener requires its mating features to already be in place).

```mermaid
flowchart TD
    A[Base Component] --> B[Sub-assembly 1: Bracket + Housing]
    A --> C[Sub-assembly 2: Motor Mount]
    B --> D[Join Sub-assembly 1 to Base]
    C --> E[Join Sub-assembly 2 to Base]
    D --> F[Install Connecting Fastener]
    E --> F
    F --> G[Final Torque Verification]
```

**Key Points**

- Precedence constraints in assembly are frequently derived from **geometric feasibility analysis** (can part X be physically inserted or removed given the current state of already-assembled parts, considering collision and access-angle constraints) rather than purely from a designer's intended logical ordering, meaning valid sequences must sometimes be computed or verified via geometric reasoning rather than assumed from an intuitive parts list order.
- Assembly precedence graphs are generally not a single linear chain but a partial order — multiple valid sequences typically exist that satisfy all precedence constraints, and this admissible-sequence set is precisely the search space over which collaborative sequencing must optimize the human-robot allocation and timing decisions.

### From Assembly Sequence Planning to Collaborative Sequencing

**Classical (Single-Agent) Assembly Sequence Planning**

- Traditional assembly sequence planning (predating HRC-specific considerations) searches the admissible sequence space to minimize a single-agent-oriented objective — typically total assembly time, tooling changeovers, or fixture reconfigurations — without considering how the sequence interacts with a division of labor across multiple heterogeneous agents.

**Collaborative Extension**

- Collaborative assembly sequencing extends this search to jointly determine both a valid sequence *and* an allocation of each sequenced operation to human or robot, such that the resulting combined objective (accounting for cycle time, ergonomic load, and the allocation-quality considerations discussed in Human-Robot Task Allocation Strategies) is optimized — not merely finding *a* valid sequence, but finding the sequence-allocation pair that best serves the joint human-robot system.

**Key Points**

- [Inference] This joint search is combinatorially larger than either classical sequence planning or task allocation alone, since the number of valid assembly sequences multiplied by the number of possible agent allocations across that sequence typically grows rapidly with assembly complexity, motivating the heuristic and decomposition-based approaches discussed below rather than exhaustive enumeration for all but the simplest assemblies.
- A sequence that is time-optimal for a single agent performing the entire assembly is not necessarily time-optimal (or even feasible) once split across two heterogeneous agents with different per-operation costs and potential parallel execution opportunities — collaborative sequencing must reconsider sequence choice, not merely allocate a sequence already fixed by single-agent optimization.

### Parallelization Opportunities Unique to Collaborative Sequencing

A key structural advantage collaborative assembly offers over single-agent assembly is the potential for **genuinely parallel execution** of non-precedence-constrained operations by different agents simultaneously:

```mermaid
flowchart TD
    A[Base Component Ready] --> B[Human: Assemble Sub-assembly 1]
    A --> C[Robot: Assemble Sub-assembly 2]
    B --> D[Synchronization Point: Join Both Sub-assemblies]
    C --> D
    D --> E[Final Fastening]
```

**Key Points**

- Operations that are not precedence-linked to each other (e.g., two independent sub-assemblies both feeding into a later joining step) can, in a collaborative context, be performed concurrently by the human and robot respectively — a parallelization opportunity that does not exist in single-agent sequential assembly, where such operations must still be performed one after another by the single available agent.
- Identifying and exploiting these parallelization opportunities is a primary source of cycle-time improvement specific to collaborative sequencing over both single-agent assembly and role-based allocation approaches that might not decompose the assembly finely enough to expose such parallel sub-assembly opportunities.
- Synchronization points (where parallel branches must rejoin before subsequent precedence-constrained operations can proceed) introduce waiting/idle-time risk if the two parallel branches have unequal duration — directly connecting collaborative sequencing to the dynamic scheduling and human-progress-estimation concerns discussed in Dynamic and Real-Time Task Scheduling, since a synchronization point's efficiency depends on accurately anticipating each branch's completion timing.

### Sequencing Optimization Formulation

Building on the assembly precedence graph $G = (V, E)$ (operations as nodes, precedence as directed edges), collaborative sequencing seeks a sequence $\sigma$ (a topological ordering of $G$) and allocation $\pi$ minimizing:

$$\min_{\sigma, \pi} \; T_{makespan}(\sigma, \pi) \quad \text{s.t. } \sigma \text{ respects } G\text{'s precedence, } \pi(\sigma_i) \in \{human, robot\}$$

where $T_{makespan}$ accounts for per-operation duration by assigned agent, parallel execution where precedence permits, and synchronization wait time at merge points.

**Key Points**

- This formulation directly composes the assembly precedence structure (a domain-specific input unique to this item) with the general allocation optimization machinery introduced in Human-Robot Task Allocation Strategies, illustrating how the general allocation framework specializes to the assembly domain via the precedence-graph constraint structure.
- [Inference] Exact optimal solution of this joint sequencing-allocation problem is generally NP-hard for realistic assembly sizes (inheriting the computational complexity of both classical assembly sequence planning and combinatorial task allocation), motivating heuristic search (e.g., genetic algorithms, simulated annealing over the joint sequence-allocation space) or decomposition strategies (sequence first, then allocate, potentially with iterative refinement) in practice.

### Handling Sequencing Flexibility for Robustness

**Key Points**

- Rather than committing to a single rigid sequence, robust collaborative sequencing often preserves flexibility — maintaining multiple valid precedence-respecting orderings as viable options — so that the runtime dynamic scheduler (per Dynamic and Real-Time Task Scheduling) can select among them based on real-time human progress and robot state, rather than being locked into a single predetermined order that may prove suboptimal given observed runtime variation.
- This connects collaborative sequencing (a more static, design-time or per-cycle planning activity) to dynamic scheduling (the runtime execution-time decision), with sequencing ideally providing a *set* of feasible options rather than a single fixed answer, for the scheduler to select from adaptively.

### Example: Precedence-Respecting Sequence Enumeration with Parallel Branch Detection (Python)

```python
from itertools import permutations

def valid_topological_orders(precedence, all_tasks):
    """
    Enumerates all precedence-respecting orderings (small-scale
    illustrative example; real assembly graphs require more
    scalable topological sort / search methods).
    """
    valid_sequences = []
    for perm in permutations(all_tasks):
        position = {task: i for i, task in enumerate(perm)}
        if all(position[pred] < position[task]
               for task, preds in precedence.items()
               for pred in preds):
            valid_sequences.append(perm)
    return valid_sequences

def identify_parallel_branches(precedence, all_tasks):
    """
    Identifies pairs of tasks with no precedence relationship
    (directly or transitively) between them - candidates for
    parallel human/robot execution.
    """
    def has_path(a, b, visited=None):
        if visited is None:
            visited = set()
        if a == b:
            return True
        visited.add(a)
        for succ, preds in precedence.items():
            if a in preds and succ not in visited:
                if has_path(succ, b, visited):
                    return True
        return False

    parallel_candidates = []
    for i, t1 in enumerate(all_tasks):
        for t2 in all_tasks[i+1:]:
            if not has_path(t1, t2) and not has_path(t2, t1):
                parallel_candidates.append((t1, t2))
    return parallel_candidates

tasks = ["base_prep", "subassembly_1", "subassembly_2", "join_all", "final_torque"]
precedence = {
    "subassembly_1": ["base_prep"],
    "subassembly_2": ["base_prep"],
    "join_all": ["subassembly_1", "subassembly_2"],
    "final_torque": ["join_all"],
}

parallel_pairs = identify_parallel_branches(precedence, tasks)
```

**Output**



```
Parallelizable task pairs (no precedence dependency): [('subassembly_1', 'subassembly_2')]
Recommendation: assign subassembly_1 and subassembly_2 to different agents
for concurrent execution, synchronizing at join_all.
```

### Ergonomic and Quality Considerations Specific to Assembly Sequencing

**Key Points**

- Sequencing choices affect not only cycle time but the physical ergonomics of the human's assigned operations in a way specific to their position within the sequence — for example, a sequence that requires the human to perform a high-precision fine-motor operation immediately after a physically strenuous operation may produce degraded quality outcomes due to fatigue-induced motor variability, a sequencing-dependent effect not captured by a pure precedence/timing model.
- Quality risk can be sequence-dependent in assembly specifically because earlier operations' precision affects the feasibility or quality of later operations (a poorly-aligned early sub-assembly step can propagate misalignment through subsequent joining operations), motivating quality-aware sequencing objectives beyond pure cycle-time minimization, particularly for sequence segments allocated to whichever agent has higher variability on the precision-critical early step.

### Comparative Summary: Sequencing Considerations by Layout Archetype

| Layout Archetype (from Workflow and Cell Layout Design) | Sequencing Implication |
| --- | --- |
| Sequential/fenced handoff | Sequence largely determined by handoff boundary; limited parallelization opportunity across the boundary |
| Shared workspace, coexistence | Turn-taking constraint adds an implicit precedence-like ordering requirement beyond pure assembly precedence |
| Shared workspace, true collaboration | Maximum parallelization opportunity; sequencing must also account for compliant/interactive operations (handover, co-manipulation) |

### Related Topics

- Human-Robot Task Allocation Strategies and Dynamic and Real-Time Task Scheduling as the general frameworks this item specializes to the assembly domain
- Workflow and Cell Layout Design for HRC for the physical layout constraints affecting feasible parallel execution
- Mixed-Initiative Planning for collaborative refinement of sequencing choices with human input
- Classical assembly sequence planning and geometric feasibility analysis methods
- Quality propagation analysis in multi-step assembly processes
- Heuristic and metaheuristic search methods (genetic algorithms, simulated annealing) for combinatorial sequencing-allocation optimization
## Constraint Based Planning and Optimization

### Definition and Scope

**Key Points**

- Constraint-based planning (CBP) is a scheduling and planning paradigm that explicitly models the limits of a production system — capacity, material, precedence, calendar, and business-rule constraints — and generates plans that satisfy all of them simultaneously, rather than generating a plan and checking constraints afterward.
- It forms the algorithmic core of most APS systems (see Advanced Planning and Scheduling Concepts) but is treated here as a distinct discipline: the mathematical and logical modeling techniques used to represent and solve constrained planning problems.
- The central shift from classical MRP is moving from a **feasibility-checking** model (plan, then verify against capacity via CRP) to a **feasibility-by-construction** model (constraints are embedded in the plan-generation process itself).

### Constraint Categories

- **Hard constraints**: Cannot be violated under any circumstance (e.g., a machine cannot process two jobs at once; material must exist before consumption; precedence sequence in a routing cannot be reordered).
- **Soft constraints**: Desirable but violable at a cost (e.g., preferred due dates, preferred resource assignment, minimizing but not eliminating overtime).
- **Business rule constraints**: Organization-specific policies layered on top of physical constraints (e.g., "Customer A's orders always take priority," "no changeovers scheduled during the night shift").

### Mathematical Formulation Approaches

#### 1. Linear and Mixed-Integer Programming (LP/MIP)

Models the scheduling problem as an objective function subject to linear constraints, with decision variables often representing binary assignment (job $i$ assigned to machine $j$ in period $t$, or not).

$$\text{Minimize } Z = \sum_{i} w_i \cdot T_i$$

subject to capacity, precedence, and assignment constraints, where $T_i$ is the tardiness of job $i$ and $w_i$ is its priority weight. [Inference] Pure MIP formulations guarantee a mathematically optimal solution but scale poorly with problem size; most commercial systems apply them only to sub-problems or smaller planning horizons rather than full-shop, full-horizon scheduling.

#### 2. Constraint Programming (CP)

Represents the problem as a set of variables, domains (possible values), and constraints, using constraint propagation to prune infeasible combinations before search, then applying backtracking search to find a feasible or optimal solution. CP is generally better suited than LP/MIP to scheduling problems with complex logical constraints (e.g., "if machine A runs job X, machine B cannot start job Y for at least 30 minutes").

#### 3. Heuristic Dispatching Rules

Simple, fast rule-based methods applied at each decision point rather than solving a global optimization problem:

- **Shortest Processing Time (SPT)**: Process the job with the shortest operation time next; minimizes average flow time.
- **Earliest Due Date (EDD)**: Process the job with the nearest due date next; minimizes maximum lateness.
- **Critical Ratio (CR)**: $CR = \dfrac{\text{Due Date} - \text{Current Date}}{\text{Remaining Lead Time}}$; prioritizes jobs with the tightest ratio of remaining time to remaining work.
- Dispatching rules are computationally cheap and scale to any problem size but produce only a feasible (not necessarily optimal) schedule.

#### 4. Metaheuristics

For large, complex problems where exact methods (LP/MIP, CP) are computationally intractable, metaheuristics search a large solution space without guaranteeing global optimality:

- **Genetic algorithms**: Evolve a population of candidate schedules through selection, crossover, and mutation toward improving fitness (the objective function).
- **Simulated annealing**: Iteratively perturbs a candidate schedule, accepting worse solutions probabilistically (decreasing over "temperature" iterations) to escape local optima.
- **Tabu search**: Iteratively explores neighboring solutions while maintaining a "tabu list" of recently visited states to avoid cycling.

```mermaid
flowchart TD
    A[Problem Definition: Variables, Domains, Constraints] --> B{Problem Size / Complexity}
    B -->|Small, well-structured| C[Exact Methods: LP/MIP or Constraint Programming]
    B -->|Large, complex, real-time| D[Heuristics: Dispatching Rules]
    B -->|Large, quality-critical, time-available| E[Metaheuristics: Genetic Algorithms, Simulated Annealing, Tabu Search]
    C --> F[Feasible + Optimal or Near-Optimal Schedule]
    D --> G[Feasible Schedule, Fast but Suboptimal]
    E --> H[Near-Optimal Schedule, Higher Solve Time]
    F --> I[Executable Schedule Pushed to ERP]
    G --> I
    H --> I
```

### Constraint Propagation Example

**Example**

Consider a simplified two-machine, three-job scheduling problem with the constraint that Job B cannot start on Machine 2 until Job A finishes on Machine 1 (precedence constraint), and Machine 1 has a single-unit capacity constraint (cannot process two jobs simultaneously).

Domain before propagation: Job B's Machine 2 start time domain is $[0, \infty)$.

After propagating the precedence constraint (Job A finishes Machine 1 at $t=2$) and the capacity constraint (only one job on Machine 1 at a time, so Job A and Job C cannot overlap on Machine 1):

$$\text{Job B Machine 2 Start} \geq 2$$

This propagation eliminates the infeasible region of the search space *before* a search algorithm evaluates it, dramatically reducing the solve space compared to a naive brute-force enumeration of all possible start times.

### Objective Function Design

Real-world constraint-based planning rarely optimizes a single objective; multi-objective formulations are typical, often combined via weighted sums or hierarchical (lexicographic) ordering:

- **Minimize total weighted tardiness**: Prioritizes on-time delivery, weighted by customer/order priority.
- **Maximize resource utilization**: Minimizes idle time on constrained resources.
- **Minimize total changeover/setup time**: Sequences jobs to group similar setups together (directly complementary to SMED efforts — see Setup Reduction and SMED).
- **Minimize WIP/inventory holding**: Discourages excessive early production ahead of need dates.

[Inference] In practice, weighted multi-objective functions require careful tuning of weight coefficients by planners familiar with the business's actual priorities, since poorly chosen weights can produce mathematically valid but operationally undesirable schedules (e.g., an "optimal" schedule that satisfies due dates but creates excessive changeovers).

### Integration with MRP/ERP Data Flow

1. ERP provides the constraint data foundation: routings (precedence), work-center calendars (capacity), BOMs (material constraints), and open/planned orders (demand).
2. The constraint-based engine ingests this data, builds the mathematical model, and solves for a feasible/optimal schedule.
3. The resulting schedule is validated against real-time shop-floor status (machine breakdowns, quality holds) and re-solved incrementally as conditions change — a process often called **reactive scheduling** or **rescheduling**.
4. Approved schedules are pushed back to ERP execution modules (shop-floor dispatch lists, work orders) for execution and actuals capture.

### Practical Limitations

- **Model fidelity vs. solve time trade-off**: A highly detailed constraint model (capturing every real-world nuance) may be computationally intractable to solve within the planning cycle's time budget; simplifications are almost always necessary.
- **Constraint volatility**: Real shop floors experience frequent unplanned events (machine downtime, quality rejects, expedited orders) that can invalidate a freshly solved optimal schedule within hours, requiring either fast re-optimization or robust/buffered scheduling approaches that tolerate some disruption.
- **Garbage-in/garbage-out sensitivity**: Constraint-based optimization is highly sensitive to the accuracy of input data (routing times, calendars, BOMs); an "optimal" solution to an inaccurate model can be worse in practice than a simpler, robust heuristic schedule.

### Related Topics

- Advanced Planning and Scheduling Concepts
- Bottleneck Identification and Management
- Drum-Buffer-Rope Scheduling and Theory of Constraints
- Dispatching Rules in Job Shop Scheduling
- Capacity Leveling and Smoothing
- Reactive and Dynamic Rescheduling
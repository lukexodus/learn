## Infinite vs Finite Loading

### Overview

Infinite loading and finite loading are two contrasting approaches to placing calculated work-center load into the production schedule during Capacity Requirements Planning (CRP) and shop floor scheduling. The distinction centers on a single question: **does the scheduling logic respect the actual, finite capacity limit of a work center when assigning work to time periods, or does it ignore that limit and simply report the resulting overload?**

This choice fundamentally shapes how capacity problems are surfaced, whether the resulting schedule is directly executable, and what class of software (classic MRP/CRP vs. Advanced Planning and Scheduling/APS) is required to support it.

### Core Definitions

- **Key Points**
  - **Infinite loading**: assigns load to the time period dictated purely by routing and lead-time-offset logic (backward or forward scheduling), regardless of whether the work center's available capacity is exceeded in that period. Capacity is treated as unlimited ("infinite") during the load-placement step; overloads are reported afterward.
  - **Finite loading**: assigns load only up to the work center's actual available capacity in each period. When capacity in a period is exhausted, additional work is automatically pushed to a later period (or, less commonly, pulled earlier if slack exists), producing a schedule that never shows a period exceeding capacity.
  - Infinite loading is a **reporting/diagnostic** approach; finite loading is a **schedule-generating/prescriptive** approach.

### Infinite Loading — Mechanics

Infinite loading is the traditional CRP approach inherited from classic MRP II systems. Each operation's load is placed into the period determined by backward (or forward) scheduling from the order due date, using standard lead-time offsets (queue, setup, run, move time), without checking whether that period's capacity is already consumed by other orders.

$$L_{wc,t} = \sum_{j=1}^{n} T_{op_j} \quad \text{(no ceiling applied at } C_{wc,t}\text{)}$$

Where $L_{wc,t}$ is total load at work center $wc$ in period $t$, and $T_{op_j}$ is the time required for each operation $j$ scheduled into that period — summed without regard to available capacity $C_{wc,t}$.

**Example**

Work Center 200 has available capacity of 400 hours/week. Backward scheduling from order due dates places the following operation loads into Week 5:

| Order | Operation Load (hrs) |
| --- | --- |
| SO-1042 | 180 |
| SO-1055 | 150 |
| SO-1061 | 120 |

Total infinite-loaded requirement for Week 5 = 180 + 150 + 120 = **450 hours**, against 400 hours available — a reported overload of 50 hours. The schedule itself is unchanged; all three orders remain shown as due in Week 5. It is left to the planner to resolve the 50-hour gap manually (overtime, resequencing, subcontracting, etc.).

```mermaid
xychart-beta
    title "Infinite Loading - Load Exceeds Capacity (svg_diagram)"
    x-axis [Week4, Week5, Week6]
    y-axis "Hours" 0 --> 500
    bar [350, 450, 300]
    line [400, 400, 400]
```

### Finite Loading — Mechanics

Finite loading applies the same set of orders and routing data but enforces the capacity ceiling $C_{wc,t}$ during placement. When cumulative load in a period would exceed available capacity, the scheduling engine defers (or otherwise reallocates) the excess to the next period with available capacity, typically respecting priority/sequencing rules (e.g., due date, priority code, critical ratio) to decide which orders get precedence for the constrained period.

$$L_{wc,t} \leq C_{wc,t} \quad \text{for all } t \text{ (enforced by construction)}$$

**Example (same orders as above, finite-loaded):**

Assume priority ranking SO-1042 > SO-1055 > SO-1061 (e.g., by due date urgency).

| Order | Priority | Load (hrs) | Scheduled Into |
| --- | --- | --- | --- |
| SO-1042 | 1 | 180 | Week 5 (180/400 used) |
| SO-1055 | 2 | 150 | Week 5 (330/400 used) |
| SO-1061 | 3 | 120 | Week 5 partial (70 hrs) + Week 6 (50 hrs) |

Week 5 is filled to exactly 400 hours; the remaining 50 hours of SO-1061 spill into Week 6, where capacity is available. The output is a schedule that is capacity-feasible by construction, but SO-1061's completion is now later than the original due-date-driven placement — a direct, visible trade-off the planner (or automatically the system) must accept or override.

```mermaid
xychart-beta
    title "Finite Loading - Load Capped at Capacity (svg_diagram)"
    x-axis [Week4, Week5, Week6]
    y-axis "Hours" 0 --> 500
    bar [350, 400, 350]
    line [400, 400, 400]
```

### Side-by-Side Comparison

| Aspect | Infinite Loading | Finite Loading |
| --- | --- | --- |
| Capacity constraint | Ignored during placement | Enforced during placement |
| Output nature | Diagnostic report (shows overloads) | Executable schedule (no overloads) |
| Order due dates | Preserved as calculated; may conflict with capacity | May shift automatically to fit capacity |
| Planner effort | High — must manually resolve every overload | Lower per-cycle, but requires trust in sequencing/priority rules |
| Sequencing logic | Not required | Required (priority, due date, setup minimization rules, etc.) |
| Computational complexity | Low | High (combinatorial sequencing problem) |
| Typical software class | Classic MRP II / CRP module | Advanced Planning and Scheduling (APS), finite scheduling engines |
| Best suited for | Medium/long-term capacity planning, aggregate feasibility checks | Short-term, detailed shop floor scheduling and sequencing |
| Risk | Overloads may go unresolved if planners don't act on reports | "Optimistic" push-outs can silently erode due-date performance if not reviewed |

### Decision Flow: When to Use Which

```mermaid
flowchart TD
    A[Planning Horizon] --> B{Time Frame?}
    B -->|Medium/Long-term - RCCP, MPS validation| C[Infinite Loading]
    B -->|Short-term - Shop Floor Execution| D{Need Executable Sequence?}
    D -->|Yes, respect finite capacity| E[Finite Loading / APS]
    D -->|No, just want visibility| F[Infinite Loading with manual review]
    C --> G[Planner reviews overloads, adjusts MPS or capacity]
    E --> H[System-generated feasible sequence, planner exception-manages]
```

- **Infinite loading** remains the standard for RCCP and classic CRP because the planning horizon is long enough that exact sequencing is premature — the goal is *visibility* into where capacity problems will occur, not a locked schedule.
- **Finite loading** is preferred for near-term, detailed shop floor scheduling where an executable, priority-respecting sequence is needed — this is the domain of Advanced Planning and Scheduling (APS) systems, finite schedulers, and increasingly, embedded finite-scheduling modules within modern ERP production scheduling boards.

### Hybrid and Practical Approaches

Many real-world implementations blend both approaches rather than choosing exclusively:

- Run **infinite loading** first (via standard CRP) to get a fast, comprehensive picture of where structural overloads exist across the full planning horizon
- Apply **finite loading/APS** only to the near-term horizon (e.g., the next 1–4 weeks) where an executable sequence is actually needed for dispatching
- Use infinite-loading CRP output to drive medium-term capacity decisions (add a shift, approve overtime budget) *before* finite scheduling is asked to sequence work into an already-adequate capacity pool

[Inference] The specific horizon split (e.g., "finite for 2 weeks, infinite beyond that") is a configuration and business-policy decision rather than a fixed standard, and varies significantly by industry, order volume, and scheduling system capability.

### Finite Scheduling Algorithms (Brief Context)

Finite loading/scheduling engines commonly rely on one or a combination of:

- **Forward finite scheduling**: schedules operations as early as capacity allows, from the order's earliest start date forward
- **Backward finite scheduling**: schedules operations as late as capacity allows while still meeting the due date, working backward; if capacity doesn't permit meeting the due date, the system flags the order as late
- **Priority/dispatching rules**: e.g., Earliest Due Date (EDD), Critical Ratio, Shortest Processing Time (SPT), used to determine sequencing order when multiple orders compete for the same constrained period
- **Optimization-based engines**: use heuristics, constraint programming, or metaheuristics (genetic algorithms, simulated annealing) to sequence for objectives beyond simple due-date adherence, such as minimizing total setup time or maximizing throughput

[Inference] The specific algorithms and optimization objectives available depend entirely on the specific APS/finite-scheduling product and its configuration; behavior should be validated against the vendor's documentation and the plant's actual routing/setup-time data.

### ERP/APS Implementation Notes

- Classic ERP CRP modules (e.g., SAP PP-CRP capacity evaluation, legacy MRP II systems) default to **infinite loading** logic for standard capacity reports
- Finite loading typically requires either a dedicated **APS module** (e.g., SAP PP/DS, Oracle Advanced Supply Chain Planning, specialized third-party finite schedulers) or a **finite-capacity scheduling board** feature increasingly embedded in mid-market and cloud ERP production scheduling tools
- Integration between infinite-loading MRP/CRP and a finite-loading APS layer typically involves passing planned/firm orders, routings, and capacity calendars from the ERP to the APS engine, then returning a sequenced, capacity-feasible schedule back to the ERP for execution and dispatching

[Inference] Exact module names, licensing structure, and integration architecture vary by ERP vendor and should be verified against current vendor documentation for any specific implementation.

### Common Pitfalls

- Assuming finite-loaded schedules are "optimal" — most finite schedulers satisfy capacity constraints and priority rules but do not guarantee a globally optimal sequence unless explicitly using an optimization engine
- Relying solely on infinite loading for short-term shop floor dispatching, leaving operators to manually resolve daily overloads that a finite scheduler could have pre-resolved
- Relying solely on finite loading for long-range planning, where its computational cost and false precision (implying a fixed sequence far in advance) outweigh its benefits
- Not reviewing where finite loading pushed orders out — automatic due-date slippage can silently accumulate and damage customer service levels if left unmonitored
- Feeding inaccurate routing/setup/run time data into a finite scheduler, which compounds error since finite engines are highly sensitive to input data precision

**Next Steps**

- Capacity Requirements Planning (CRP) and load reporting
- Advanced Planning and Scheduling (APS) systems and architecture
- Priority/dispatching rules: EDD, Critical Ratio, SPT
- Rough Cut Capacity Planning (RCCP) methods
- Input/Output Control and queue management
- Theory of Constraints (TOC) and bottleneck-focused scheduling
- Production Activity Control (PAC) and shop floor dispatching
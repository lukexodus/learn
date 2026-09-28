## Task-Based Framework of Automation and Employment


### Definition and Conceptual Foundation

The task-based framework of automation and employment treats a **job as a bundle of discrete tasks** rather than as a single indivisible unit that is either automated or not. This reframing, most prominently developed by economists Daron Acemoglu and Pascual Restrepo (building on earlier work by Autor, Levy, and Murnane), is now the dominant analytical framework in labor economics for understanding how automation affects employment and wages, and it directly parallels — at the level of an entire labor market — the same task-decomposition logic underlying dynamic function allocation at the level of a single operator's workstation.

The core conceptual move is separating "automation of a job" (an imprecise, binary framing) into "automation of specific tasks within a job's task bundle," which then interacts with which tasks remain, which new tasks are created, and how the remaining task bundle is reallocated across workers — producing effects that are frequently net-negative for some worker groups and net-positive for others simultaneously, rather than a single aggregate "jobs gained or lost" figure.

### The Task-Based Production Model

In the Acemoglu-Restrepo formalization, production requires completing a continuum or set of tasks. Each task can, in principle, be performed by labor, capital (automated systems), or both, with relative cost/productivity determining which factor actually performs it in equilibrium. Automation is modeled as an expansion of the *set of tasks capital can perform*, which shifts tasks from the labor-performed set to the capital-performed set.

This structure yields several distinct, simultaneously operating channels through which automation affects employment, distinguished explicitly in this framework rather than collapsed into a single "automation effect":

#### 1. Displacement Effect

Tasks previously performed by labor are now performed by capital, directly reducing labor demand for those specific tasks — the most intuitive and most commonly discussed channel, but only one of several in this framework.

#### 2. Productivity Effect

Automating a task typically reduces production costs, which — depending on price elasticity of demand and market structure — can increase output and thus increase demand for labor in the non-automated tasks that remain, partially or fully offsetting displacement.

#### 3. Capital Accumulation Effect

Lower effective production costs can increase capital investment more broadly, indirectly raising demand for complementary labor tasks not directly automated.

#### 4. New Task Creation (Reinstatement Effect)

Automation of existing tasks can create demand for entirely new task categories not previously part of the job's task bundle (e.g., a new category of oversight, maintenance, or exception-handling work — directly parallel to the "new structural roles" pattern from the restructuring item earlier in this syllabus), reinstating labor demand in tasks that did not previously exist.

**Key Points**

- The task-based framework's central empirical claim is that net employment and wage effects depend on the *relative magnitude* of displacement versus reinstatement/productivity/capital-accumulation effects, not on the mere existence of automation — meaning identical automating technology can have different net effects across sectors and time periods depending on which channel dominates.
- This framework directly explains why aggregate labor-market automation research and firm/operator-level ergonomics research (the preceding chapters) are complementary rather than contradictory: task-based labor economics addresses which tasks are automated *across a labor market*, while dynamic function allocation and Levels of Automation address how a *specific remaining human task* is executed once the task bundle has been determined.
- Acemoglu and Restrepo's empirical work finds that recent decades of automation (particularly robotics) have shown displacement effects exceeding reinstatement effects for certain worker groups (notably non-college-educated workers in manufacturing-exposed regions), a finding central to their argument that automation's net labor-market effect is not automatically self-correcting and depends on the specific technologies and policy context involved. [Inference: this is a documented empirical finding for the specific time periods, sectors, and geographies studied by this research program; it is not a universal law describing all automation episodes.]

### Task-Based Framework Structure

```mermaid
flowchart TD
    A[Job = bundle of discrete tasks] --> B[Automation expands capital-performable task set]
    B --> C[Displacement Effect: tasks shift labor to capital]
    B --> D[Productivity Effect: lower costs, higher output]
    B --> E[Capital Accumulation Effect: broader investment increase]
    B --> F[Reinstatement Effect: new task categories created]
    C --> G[Net labor demand and wage effect]
    D --> G
    E --> G
    F --> G
    G --> H{Which effect dominates}
    H -->|Displacement dominates| I[Net negative employment/wage effect for affected group]
    H -->|Reinstatement/productivity dominate| J[Net positive or neutral employment/wage effect]
```

### Relationship to Skill-Biased and Routine-Biased Technical Change

The task-based framework supersedes and generalizes two earlier, more restrictive frameworks worth distinguishing:

| Framework | Core Claim | Limitation Addressed by Task-Based Model |
| --- | --- | --- |
| Skill-Biased Technical Change (SBTC) | Automation systematically favors high-skill over low-skill labor | Does not explain declining demand for some middle-skill *and* the polarization pattern (growth at both high- and low-skill ends) observed empirically |
| Routine-Biased Technical Change (RBTC) | Automation targets routine (codifiable) tasks specifically, regardless of skill level, producing labor market polarization | Does not incorporate the reinstatement/new-task-creation channel; treats task set as fixed rather than dynamically expanding |
| Task-Based Framework (Acemoglu-Restrepo) | Generalizes RBTC by modeling the task set itself as dynamic — capital's task-performance capability expands, but new tasks are also continuously created | Current dominant framework; explicitly models both displacement and reinstatement as coexisting, competing channels |

### Example

Consider bank teller employment following the widespread adoption of automated teller machines (ATMs) and later online banking. The displacement effect reduced demand for the routine cash-handling task component of the teller role. However, documented research on this specific case (Bessen, 2015) finds that total teller employment did not decline as sharply as a pure displacement model would predict, because lower per-branch operating costs (productivity effect) enabled banks to profitably open more branches, and the teller role itself was reinstated around new task bundles — relationship banking, product sales, and problem resolution — tasks ATMs could not perform. This case is frequently cited in task-based labor economics precisely because it demonstrates multiple channels operating simultaneously with a documented net outcome, rather than a simple binary "job lost to automation" narrative.

### Design and Policy Considerations

- **Task-level rather than occupation-level analysis is more accurate**: Predicting automation's employment effects at the level of named *occupations* ("will accountants be automated") is less analytically precise than task-level analysis, since most occupations contain a mix of automatable and non-automatable tasks, and the reinstatement effect specifically operates by creating new tasks within or adjacent to existing occupations.
- **Reinstatement is not automatic**: The framework's authors emphasize that new task creation is not a guaranteed byproduct of automation — it depends on continued innovation, investment, and in some analyses, deliberate policy choices, making reinstatement a contingent outcome rather than a natural economic law.
- **Distributional effects matter independently of net aggregate effects**: Even when reinstatement offsets displacement at an aggregate level, the specific workers experiencing displacement are frequently not the same workers benefiting from reinstatement (differing skills, geography, timing), producing real distributional harm even in scenarios with a net-neutral or net-positive aggregate employment effect.
- **Connects directly to organizational-level restructuring**: The new-task-creation/reinstatement channel at the macro labor-market level is the aggregate expression of the same new-role-creation pattern documented at the organizational level in the restructuring item earlier in this syllabus.

**Related Topics**

- Organizational restructuring around automated systems
- Skill-biased and routine-biased technical change
- Reskilling and workforce transition planning
- Labor market polarization
- Automation and wage inequality
- Employee acceptance of and resistance to automation
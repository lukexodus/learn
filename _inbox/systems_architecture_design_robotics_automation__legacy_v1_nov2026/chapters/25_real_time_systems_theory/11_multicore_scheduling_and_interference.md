## Multicore Scheduling and Interference


### Overview

A multicore processor places several processing cores on one chip, usually with private first-level (and often second-level) caches and shared resources further out: a last-level cache (LLC), a memory controller, DRAM, an on-chip interconnect, and peripherals. For real-time systems this creates two coupled problems:

1. **Scheduling:** deciding which job runs on which core and when. Uniprocessor results (the critical instant, optimality of EDF, response time analysis) do not carry over directly, and several of them fail outright.
2. **Interference:** the execution time of a task on one core depends on what other cores do at the same time, because they contend for shared hardware. The WCET $C_i$ that every scheduling analysis consumes is no longer a property of the code alone.

The two problems cannot be separated. A schedulability proof is only as sound as the WCET values it uses, and those values are only valid under a stated bound on cross-core interference.

This reference covers:

- the multiprocessor task model and the taxonomy of scheduling approaches (partitioned, global, semi-partitioned, clustered);
- why uniprocessor intuitions fail (Dhall's effect, scheduling anomalies, no critical instant);
- partitioning heuristics and bin-packing analysis;
- global scheduling algorithms (global EDF, global fixed priority, Pfair/LLREF) and their schedulability tests;
- semi-partitioned scheduling;
- locking protocols across cores;
- hardware interference channels (caches, memory, interconnect, bus, shared peripherals) and their quantification;
- mitigation (cache partitioning, bandwidth regulation, bank partitioning, core isolation, and the 1-active-core and memory-phase models);
- interference-aware response time analysis;
- Linux configuration and measurement;
- a robotics case study, a reference implementation, common pitfalls, and validation practice.

**Key Points**

- Multicore scheduling is harder than uniprocessor scheduling in a precise sense: most multiprocessor feasibility problems are NP-hard, and no known optimal online algorithm exists for sporadic tasks.
- Partitioned scheduling reduces the problem to $m$ uniprocessor problems plus bin packing, which is why it dominates safety-critical practice.
- Interference through shared hardware can inflate execution times by large factors on commodity processors. The size of the effect depends on the platform and workload, and should be measured, not assumed.
- Isolation mechanisms (cache partitioning, bandwidth regulation, core and interrupt isolation) convert unbounded interference into bounded interference, which is a prerequisite for a defensible bound.

---

### Multiprocessor Task Model and Terminology

The sporadic task model extends to $m$ identical processors (cores).

| Symbol | Meaning |
| --- | --- |
| $m$ | Number of cores |
| $\tau_i = (C_i, T_i, D_i)$ | WCET, minimum inter-arrival time, relative deadline |
| $U_i = C_i / T_i$ | Utilization of task $i$ |
| $U_{sum} = \sum_i U_i$ | Total utilization |
| $U_{max} = \max_i U_i$ | Largest single-task utilization |
| $\delta_i = C_i / \min(D_i, T_i)$ | Density of task $i$ |
| $\Gamma$ | The task set |

**Platform classes**

- **Identical:** all cores have the same speed.
- **Uniform:** cores have different but constant speeds.
- **Heterogeneous (unrelated):** execution time depends on the (task, core) pair, as on big.LITTLE or CPU+GPU systems.

**Job-level and task-level migration**

| Level | Meaning |
| --- | --- |
| No migration | A task always runs on one core (partitioned) |
| Task-level migration | A job runs on one core, but different jobs of a task may run on different cores |
| Job-level migration | A single job may move between cores during execution (full global scheduling) |

**Priority classes**

- **Fixed task priority:** one static priority per task.
- **Fixed job priority:** priority fixed per job, may vary between jobs (EDF).
- **Dynamic priority:** priority may change during job execution (LLF, Pfair).

---

### Taxonomy of Multiprocessor Scheduling

```mermaid
flowchart TD
    A["Multiprocessor scheduling"] --> B["Partitioned<br/>each task bound to one core"]
    A --> C["Global<br/>one queue, jobs migrate freely"]
    A --> D["Semi-partitioned<br/>most tasks bound, few split across cores"]
    A --> E["Clustered<br/>global within groups of cores"]
    B --> B1["Per-core FP or EDF<br/>plus bin packing"]
    C --> C1["Global EDF, global FP,<br/>Pfair, LLREF"]
    D --> D1["EDF-fm, EDF-WM,<br/>C=D splitting"]
    E --> E1["Global within a cluster<br/>partitioned across clusters"]
```

| Approach | Advantages | Disadvantages |
| --- | --- | --- |
| Partitioned | Uniprocessor analysis per core; no migration cost; per-core cache locality; simple, certifiable; locking is local unless resources are global | Bin-packing problem (NP-hard); capacity lost to fragmentation; cannot use idle capacity on another core; utilization bound below $m$ |
| Global | Work-conserving across cores; handles dynamic load well; no allocation step | Migration cost (cache and TLB reload); weaker analysis (more pessimistic); anomalies; harder to reason about locks and interference |
| Semi-partitioned | Close to partitioned in cost, higher achievable utilization | Splitting adds analysis complexity; split tasks migrate and see more interference |
| Clustered | Compromise: migration only within a cluster sharing a cache | Needs both allocation and intra-cluster analysis |

**Practical note.** Partitioned scheduling is the default in industrial safety-critical systems (AUTOSAR multicore OS, ARINC 653 on multicore, most PLC runtimes). Global scheduling is common in general-purpose systems (Linux `SCHED_FIFO`/`SCHED_RR` with unconstrained affinity, `SCHED_DEADLINE` with default affinity), whose behavior is harder to bound.

---

### Why Uniprocessor Intuition Fails

#### No critical instant

On a uniprocessor under fixed-priority preemptive scheduling, the worst case for a task occurs when it is released simultaneously with all higher-priority tasks (the critical instant). On a multiprocessor under global scheduling, **no such simple worst-case release pattern is known**. Releasing all tasks synchronously is *not* always the worst case, which makes exact analysis hard and forces sufficient (pessimistic) tests, as in the global schedulability tests below.

#### Dhall's effect

Dhall and Liu (1978) showed that global EDF and global RM can fail at a total utilization barely above 1, regardless of $m$.

**Construction.** Take $m$ light tasks $\tau_1, \dots, \tau_m$, each with $C = 2\epsilon$ and $T = D = 1$, and one heavy task $\tau_{m+1}$ with $C = 1$ and $T = D = 1 + \epsilon$. The total utilization is

$$U_{sum} = m \cdot 2\epsilon + \frac{1}{1+\epsilon} \to 1 \quad (\epsilon \to 0)$$

so a task set that fits on $m$ cores with plenty of idle capacity looks nearly full on one. Under global EDF the $m$ light tasks have earlier deadlines (1 versus $1 + \epsilon$), so they occupy all $m$ cores for $2\epsilon$. The heavy task can then start only at time $2\epsilon$, leaving $1 + \epsilon - 2\epsilon = 1 - \epsilon < 1 = C_{m+1}$ time before its deadline, so it misses. A partitioned assignment (heavy task alone on one core, light tasks on the others) schedules the same set trivially.

**Consequence.** For global EDF and global RM the guaranteed utilization bound is not $m$ but a function that degrades toward $1$ when a single task has high utilization. Practical remedies: separate heavy tasks (partition them) and run only light tasks globally, or use priority assignments that give heavy tasks the highest priority (RM-US).

#### Scheduling anomalies

Multiprocessor scheduling is subject to **anomalies**: changes that look beneficial can make a schedulable system unschedulable. Graham's classical anomalies for non-preemptive and precedence-constrained scheduling include:

- reducing a job's execution time can cause a deadline miss;
- adding a processor can lengthen the schedule;
- relaxing precedence constraints can lengthen the schedule.

For preemptive global scheduling of independent sporadic tasks, fixed-priority and EDF are *sustainable* with respect to shorter execution times and longer periods in the analyses typically used, but **sustainability is test-specific**: a particular sufficient test may not be sustainable even if the scheduler is. Check the sustainability claims of the specific analysis used [Inference: stated generally, since sustainability results differ by algorithm and test].

#### Computational complexity

- Partitioning for a fixed number of cores is a bin-packing problem and NP-hard in the strong sense.
- Feasibility for sporadic tasks on multiprocessors is not known to have an exact polynomial test, and for several variants is NP-hard or co-NP-hard.
- There is **no optimal online algorithm** for scheduling arbitrary sporadic task sets on multiprocessors (Fisher and Baruah; Dertouzos and Mok for the underlying impossibility results), in contrast with EDF on a uniprocessor.

---

### Partitioned Scheduling

#### Structure

Each task is assigned to exactly one core (a **partition**). Each core then runs a uniprocessor scheduler (fixed priority or EDF), analyzed with the tools of uniprocessor schedulability analysis (response time analysis, processor demand criterion). The allocation step is bin packing, with bins of capacity determined by the per-core schedulability test.

#### Allocation heuristics

| Heuristic | Rule |
| --- | --- |
| First-Fit (FF) | Put the task in the lowest-numbered core on which it passes the schedulability test |
| Best-Fit (BF) | Put the task on the feasible core with the least remaining capacity |
| Worst-Fit (WF) | Put the task on the feasible core with the most remaining capacity (spreads load) |
| Next-Fit (NF) | Keep filling the current core, move on when a task does not fit |
| "Decreasing" variants (FFD, BFD, WFD) | Sort tasks by non-increasing utilization (or density) first |

The schedulability test used as the admission criterion can be a utilization bound or, more accurately, exact response time analysis (or the demand bound function for EDF). Using exact RTA in first-fit-decreasing typically yields better packings than utilization bounds.

#### Bounds

For partitioned EDF with implicit deadlines, any task set with

$$U_{sum} \le \frac{m + 1}{2}$$

can be partitioned by any reasonable allocation heuristic for tasks with small utilizations, and the worst-case bound is tighter in terms of $U_{max}$. Lopez, Diaz, and Garcia (2004) give the bound for partitioned EDF with first-fit:

$$U_{sum} \le \frac{\beta m + 1}{\beta + 1}, \qquad \beta = \left\lfloor \frac{1}{U_{max}} \right\rfloor$$

For example, if every task has $U_i \le 0.5$ ($\beta = 2$) and $m = 4$, then $U_{sum} \le (8 + 1)/3 = 3$ is sufficient for first-fit EDF partitioning. As $U_{max}$ shrinks, $\beta$ grows and the bound approaches $m$. [Verify the precise statement against the original paper before using it for certification.]

For partitioned fixed priority (RM per core), the worst-case utilization bound is considerably lower than the EDF case, but exact RTA-based first-fit performs far better than the bound in practice.

#### Worked example: first-fit decreasing with RTA

Six tasks, two cores (times in ms, implicit deadlines, rate-monotonic priorities on each core):

| Task | $C$ | $T = D$ | $U$ |
| --- | --- | --- | --- |
| $\tau_A$ | 4 | 10 | 0.40 |
| $\tau_B$ | 3 | 8 | 0.375 |
| $\tau_C$ | 6 | 20 | 0.30 |
| $\tau_D$ | 5 | 20 | 0.25 |
| $\tau_E$ | 2 | 10 | 0.20 |
| $\tau_F$ | 1 | 5 | 0.20 |

Total utilization: $0.40 + 0.375 + 0.30 + 0.25 + 0.20 + 0.20 = 1.725$.

Sort by decreasing utilization: $\tau_A, \tau_B, \tau_C, \tau_D, \tau_E, \tau_F$.

1. $\tau_A \to$ core 1 (empty). Core 1: $\{\tau_A\}$, $U = 0.40$.
2. $\tau_B \to$ core 1? Tasks $\{\tau_B (T=8), \tau_A (T=10)\}$ in RM order. RTA: $R_B = 3$. $R_A$: $4 \to 4 + \lceil 4/8 \rceil \cdot 3 = 7 \to 4 + \lceil 7/8 \rceil \cdot 3 = 7$. $R_A = 7 \le 10$ ✓. Core 1: $\{\tau_B, \tau_A\}$, $U = 0.775$.
3. $\tau_C$ ($C=6$, $T=20$) $\to$ core 1? Priority order $\tau_B, \tau_A, \tau_C$. $R_C$: $6 \to 6 + \lceil 6/8 \rceil \cdot 3 + \lceil 6/10 \rceil \cdot 4 = 13 \to 6 + \lceil 13/8 \rceil \cdot 3 + \lceil 13/10 \rceil \cdot 4 = 6 + 6 + 8 = 20 \to 6 + \lceil 20/8 \rceil \cdot 3 + \lceil 20/10 \rceil \cdot 4 = 6 + 9 + 8 = 23 > 20$ ✗. Does not fit; place on core 2. Core 2: $\{\tau_C\}$, $U = 0.30$.
4. $\tau_D$ ($C=5$, $T=20$) $\to$ core 1? Priorities $\tau_B, \tau_A, \tau_D$: $R_D$: $5 \to 5 + 3 + 4 = 12 \to 5 + \lceil 12/8 \rceil \cdot 3 + \lceil 12/10 \rceil \cdot 4 = 5 + 6 + 8 = 19 \to 5 + \lceil 19/8 \rceil \cdot 3 + \lceil 19/10 \rceil \cdot 4 = 5 + 9 + 8 = 22 > 20$ ✗. Core 2? $\{\tau_C, \tau_D\}$ both $T = 20$, equal priority: treat worst case as one preempting the other: $R = 5 + 6 = 11 \le 20$ ✓ (and $6 + 5 = 11$). Core 2: $\{\tau_C, \tau_D\}$, $U = 0.55$.
5. $\tau_E$ ($C=2$, $T=10$) $\to$ core 1? Priorities by RM: $\tau_B (8), \tau_A (10), \tau_E (10)$, equal-period tie: analyze $\tau_E$ as lower than $\tau_A$. $R_E$: $2 \to 2 + 3 + 4 = 9 \to 2 + \lceil 9/8 \rceil \cdot 3 + \lceil 9/10 \rceil \cdot 4 = 2 + 6 + 4 = 12 > 10$ ✗. Core 2? Priorities $\tau_E (10), \tau_C (20), \tau_D (20)$: $R_E = 2$ ✓. $R_C$: $6 \to 6 + \lceil 6/10 \rceil \cdot 2 = 8 \to 8$ ✓ ($\le 20$). $R_D$ (below $\tau_C$ by tie-break): $5 \to 5 + 2 + 6 = 13 \to 5 + \lceil 13/10 \rceil \cdot 2 + 6 = 5 + 4 + 6 = 15 \to 5 + \lceil 15/10 \rceil \cdot 2 + 6 = 15$ ✓. Core 2: $\{\tau_E, \tau_C, \tau_D\}$, $U = 0.75$.
6. $\tau_F$ ($C=1$, $T=5$) $\to$ core 1? Highest priority ($T=5$): $R_F = 1$. Then $\tau_B$: $3 \to 3 + \lceil 3/5 \rceil \cdot 1 = 4 \to 4$ ✓. $\tau_A$: $4 \to 4 + 1 + 3 = 8 \to 4 + \lceil 8/5 \rceil \cdot 1 + \lceil 8/8 \rceil \cdot 3 = 4 + 2 + 3 = 9 \to 4 + \lceil 9/5 \rceil \cdot 1 + \lceil 9/8 \rceil \cdot 3 = 4 + 2 + 6 = 12 > 10$ ✗. Core 2: priorities $\tau_F (5), \tau_E (10), \tau_C (20), \tau_D (20)$: $R_F = 1$; $R_E$: $2 \to 2 + 1 = 3$ ✓; $R_C$: $6 \to 6 + \lceil 6/5 \rceil \cdot 1 + \lceil 6/10 \rceil \cdot 2 = 6 + 2 + 2 = 10 \to 6 + \lceil 10/5 \rceil \cdot 1 + \lceil 10/10 \rceil \cdot 2 = 6 + 2 + 2 = 10$ ✓; $R_D$: $5 \to 5 + 1 + 2 + 6 = 14 \to 5 + \lceil 14/5 \rceil \cdot 1 + \lceil 14/10 \rceil \cdot 2 + 6 = 5 + 3 + 4 + 6 = 18 \to 5 + \lceil 18/5 \rceil \cdot 1 + \lceil 18/10 \rceil \cdot 2 + 6 = 5 + 4 + 4 + 6 = 19 \to 5 + \lceil 19/5 \rceil \cdot 1 + \lceil 19/10 \rceil \cdot 2 + 6 = 5 + 4 + 4 + 6 = 19$ ✓ ($\le 20$). Core 2: all six... all of $\{\tau_F, \tau_E, \tau_C, \tau_D\}$ fit, $U = 0.95$.

**Result:** Core 1: $\{\tau_B, \tau_A\}$ ($U = 0.775$), Core 2: $\{\tau_F, \tau_E, \tau_C, \tau_D\}$ ($U = 0.95$). The packing is feasible, but unbalanced, and core 2 has little slack (its $\tau_D$ has $R = 19$ against $D = 20$). A worst-fit variant or a re-optimization targeting maximum per-core slack would balance the load better, which matters because WCET uncertainty and interference inflation consume slack. This also illustrates the key practical point: **the partition should be evaluated on slack after interference inflation, not on utilization alone**.

---

### Global Scheduling

#### Global fixed priority and global EDF

All ready jobs sit in one queue, and the $m$ highest-priority (or earliest-deadline) jobs run on the $m$ cores. Jobs may migrate at any time (job-level migration).

##### Utilization-based tests (implicit deadlines)

| Algorithm | Sufficient condition | Notes |
| --- | --- | --- |
| Global EDF (GFB, Goossens, Funk, Baruah 2003) | $U_{sum} \le m\,(1 - U_{max}) + U_{max}$ | Degrades as $U_{max}$ grows; recovers Dhall's effect |
| Global RM (ABJ, Andersson, Baruah, Jonsson 2001) | $U_{sum} \le \frac{m^2}{3m - 2}$ and $U_{max} \le \frac{m}{3m - 2}$ | Tends to about $m/3$ for large $m$ |
| RM-US[$m/(3m-2)$] | $U_{sum} \le \frac{m^2}{3m - 2}$ | Tasks with $U_i > m/(3m-2)$ get the highest priority, the rest RM; removes the $U_{max}$ restriction |
| EDF-US[$m/(2m-1)$] | $U_{sum} \le \frac{m^2}{2m - 1}$ | Heavy tasks get highest priority, others EDF; tends to $m/2$ |

For $m = 4$ and $U_{max} = 0.3$, the GFB bound for global EDF is $4 \times 0.7 + 0.3 = 3.1$, so up to 77.5% utilization of the 4-core platform is guaranteed. For $U_{max} = 0.9$ the bound is $4 \times 0.1 + 0.9 = 1.3$, only 32.5%, illustrating Dhall's effect.

##### Interference-based response time analysis (global FP)

The established approach bounds the **interference** of higher-priority tasks within a window $L$ and divides by $m$, because on $m$ cores the interference is spread over several processors. A widely used form (Bertogna and Cirinei, 2007) iterates

$$R_k = C_k + \left\lfloor \frac{1}{m} \sum_{i \in \mathrm{hp}(k)} \min\bigl(W_i(R_k),\; R_k - C_k + 1\bigr) \right\rfloor$$

where the **workload bound** of task $\tau_i$ in a window of length $L$ is

$$W_i(L) = N_i(L)\,C_i + \min\bigl(C_i,\; L + D_i - C_i - N_i(L)\,T_i\bigr), \qquad N_i(L) = \left\lfloor \frac{L + D_i - C_i}{T_i} \right\rfloor$$

The $\min(\cdot, R_k - C_k + 1)$ term caps each task's contribution at the length of the window in which $\tau_k$ can actually be interfered with (a task cannot interfere with $\tau_k$ on more than one core at a time within that window). The iteration starts from $R_k = C_k$ and either converges (and $R_k \le D_k$ means schedulable) or exceeds $D_k$.

This test is **sufficient only**, and it is considerably more pessimistic than uniprocessor RTA, mainly because the carry-in (jobs of $\tau_i$ released before the window that still execute inside it) must be bounded conservatively. Refinements (Guan et al., 2009; Davis and Burns, 2011) separate carry-in and non-carry-in tasks and bound the number of carry-in tasks by $m - 1$ at most, which tightens the analysis.

[Inference: the exact constants and the carry-in treatment differ across published tests (BCL, RTA-LC, and others). Verify the specific formulation against the source paper before implementing it for a certification argument.]

#### Fluid-based and optimal global algorithms

| Algorithm | Idea | Property | Cost |
| --- | --- | --- | --- |
| Pfair / PD$^2$ | Each task progresses at its rate $U_i$ in unit quanta, with lag bounded by 1 | Optimal for implicit-deadline periodic tasks: schedules any set with $U_{sum} \le m$ | Very frequent preemptions and migrations at quantum boundaries |
| LLREF (Largest Local Remaining Execution First) | Fluid scheduling at event boundaries (task releases, local-remaining-time events) | Optimal for implicit-deadline periodic tasks | Many migrations |
| RUN (Reduction to Uniprocessor) | Reduces the multiprocessor problem to a series of uniprocessor problems by dual transformation | Optimal for implicit-deadline periodic and sporadic tasks | Far fewer preemptions than Pfair; complex to implement |
| U-EDF | EDF-based, aims to be optimal with lower overhead | Optimal for sporadic implicit-deadline tasks | Complex |

These **optimal** algorithms achieve $U_{sum} \le m$ but at a preemption and migration overhead that often cancels the theoretical advantage on real hardware with expensive cache reloads. They are mostly of theoretical and research interest for the implicit-deadline model, and are rarely used in industrial safety-critical systems.

#### Migration cost

Each migration forces cache (and TLB) reload on the destination core. A schedulability test that treats migration as free is optimistic. The cost can be bounded using **cache-related preemption and migration delay (CRPMD)** analysis, and added to the WCET or modeled as an additional term, which tends to make global scheduling look worse than its idealized analysis suggests.

---

### Semi-Partitioned Scheduling

Semi-partitioned algorithms assign most tasks to cores (partitioned), and **split** a few tasks across two cores, which fills the fragmentation gaps that pure partitioning leaves.

**Typical construction.**

1. Run a bin-packing heuristic.
2. When a task does not fit completely on any core, split its execution budget: part on core $p$ and the remaining part on core $q$, with timing constraints ensuring the two parts never execute at the same time (the job migrates once per period, from $p$ to $q$).
3. Analyze each core with a uniprocessor test, where the split task appears as two sub-tasks with adjusted deadlines (or release offsets).

| Algorithm family | Splitting rule | Result |
| --- | --- | --- |
| EDF-fm (fixed-and-migrating) | At most $m - 1$ tasks migrate, split by fractions of jobs | Bounded tardiness for soft real-time |
| EDF-WM (window-constrained migration) | A split task's job is divided into time windows, one per core | Hard real-time, high utilization bounds |
| C=D splitting | Split into a first part with $C_1 = D_1$ (executes with zero laxity, so effectively highest priority under EDF) and a second part on another core | Often near-optimal in practice for EDF per core |
| FP-based semi-partitioned (for example RM-TS) | Fixed-priority variants with task splitting | Utilization bounds above partitioned FP |

**Key idea of C=D.** The first sub-task has deadline equal to its execution time, so under EDF it runs immediately upon release and cannot be delayed. The second sub-task then has a deadline of $D - C_1$ on the other core. This keeps a job's two parts sequential by construction.

Semi-partitioned scheduling achieves higher utilization than partitioning with low migration overhead (one migration per job per split task), and is available in some research kernels. Linux `SCHED_DEADLINE` supports partitioning through affinity but does not implement C=D splitting natively [verify against the kernel version in use].

---

### Resource Sharing Across Cores

Locking on a multiprocessor differs from the uniprocessor case, because a task can be blocked by a task on **another core** that no local priority mechanism can preempt. Local priority inheritance and ceiling protocols do not suffice.

| Protocol | Style | Principle |
| --- | --- | --- |
| MPCP (Multiprocessor Priority Ceiling Protocol) | Suspension-based | Global resources are accessed at priority above any local task's, queued in priority order |
| MSRP (Multiprocessor SRP) | Spin-based | A task spins non-preemptively when a global resource is busy; FIFO ordering of spinners |
| FMLP / FMLP+ | Spin for short, suspend for long resources | Combines spinning and suspension; FIFO queues |
| OMLP | Suspension-based, asymptotically optimal blocking | Priority-inheritance-based with $O(m)$ blocking |
| MrsP | Spin-based with helping | Ceiling-based priorities, a preempted holder is helped by spinners on other cores |
| Lock-free or wait-free designs | No blocking | Preferred where possible |

**Spin versus suspend.** Spin locks waste CPU while waiting but have no context-switch cost, so they suit short critical sections. Suspension frees the CPU for other tasks but adds scheduling overhead and priority-inversion complications. As a rule of thumb, spin when the critical section is shorter than twice the context-switch time [Inference: a heuristic, not a derived bound].

**Blocking terms.** The remote blocking time of a task includes (a) the time a lock holder on another core takes to finish its critical section, and (b) queuing behind other waiting tasks on other cores. In MSRP, spin time is charged to the spinning task's WCET (inflating $C_i$), and with FIFO queuing a task can wait for up to one critical section per other core, so the bound grows linearly with $m$.

**Design guidance.** Minimize shared resources across cores. Partition data so each core owns its working set, communicate across cores through single-writer lock-free channels (SPSC rings, triple buffers), and keep any global lock's critical sections tiny and measured.

---

### Interference Through Shared Hardware

Even with a perfect partitioned schedule, a task's execution time changes with the activity on other cores. The principal **interference channels** on a commodity multicore:

```mermaid
flowchart TD
    A["Core 0 task"] --> L1a["Private L1 / L2"]
    B["Core 1 task"] --> L1b["Private L1 / L2"]
    C["Core 2 task"] --> L1c["Private L1 / L2"]
    L1a --> LLC["Shared last-level cache<br/>(capacity and conflict interference)"]
    L1b --> LLC
    L1c --> LLC
    LLC --> IC["Interconnect / bus<br/>(arbitration interference)"]
    IC --> MC["Memory controller<br/>(queueing, bank and row-buffer conflicts)"]
    MC --> DRAM["DRAM banks<br/>(refresh, row-buffer state)"]
    IC --> PER["Shared peripherals and I/O<br/>(DMA, interrupt controller)"]
```

| Channel | Mechanism | Effect |
| --- | --- | --- |
| Shared LLC (capacity) | Another core's data evicts a task's lines from the shared cache | Extra misses; the task's working set no longer stays cached |
| Shared LLC (bandwidth and ports) | Concurrent accesses to cache banks and queues | Queuing delay |
| Cache coherence traffic | Writes to shared lines invalidate copies in other cores' caches; false sharing | Misses and bus traffic even when tasks logically share nothing |
| Interconnect and bus | Arbitration among cores, GPU, and DMA | Waiting for grant |
| Memory controller | Request queues, scheduling policy (for example FR-FCFS favors row-buffer hits) | Latency varies with others' access patterns |
| DRAM banks and rows | Bank conflicts and row-buffer misses; refresh cycles | Higher latency when co-runners hit the same bank |
| Hardware prefetchers | Prefetch traffic competes for bandwidth and pollutes caches | Both help and hurt, depending on pattern |
| Shared TLB or page-walk hardware (on some designs) | Contention for translation resources | Extra translation latency |
| Power and thermal | Shared power envelope, turbo, and throttling | Frequency changes affect all cores |
| Interrupts and shared devices | A device interrupt routed to a core steals time; DMA competes for memory | Added delay |

**Magnitude.** Published measurements on commodity ARM and x86 multicore platforms report execution time slowdowns from modest to very large when a task runs against adversarial co-runners, and memory-intensive tasks are the most affected. Some studies report slowdowns of an order of magnitude or more on platforms with weakly isolated memory systems [Unverified: the actual factor is platform-specific and workload-specific, so measure on the target]. A **bandwidth-hogging** co-runner (streaming writes to many banks) is a typical worst case.

**Interference is not symmetric.** A memory-bound task is a strong victim and a strong aggressor. A compute-bound task that fits in the L1 cache is nearly immune and barely interferes. Classifying tasks by memory intensity guides placement.

#### Model: isolation WCET plus interference

A common analysis structure separates the two contributions:

$$C_i^{\mathrm{multi}} = C_i^{\mathrm{iso}} + I_i$$

where $C_i^{\mathrm{iso}}$ is the WCET measured or analyzed in isolation, and $I_i$ is a bound on the additional delay caused by other cores. The interference bound $I_i$ can be derived from:

- the **number of memory accesses** $A_i$ of the task (from static analysis or hardware counters) multiplied by a **worst-case per-access delay** $\delta$ caused by contention. For a round-robin arbiter among $m$ cores, each access waits at most for one access from each other core ahead of it, giving roughly $\delta \le (m - 1)\, d_{\mathrm{access}}$, so

$$I_i \le A_i \cdot (m - 1) \cdot d_{\mathrm{access}}$$

- the **bandwidth budgets** of co-running cores, when a regulator bounds their access rate: within any window $L$, the aggressor cores can inject at most $\sum_{c \ne p} Q_c \lceil L / P_{reg} \rceil$ requests, with each costing at most $d_{\mathrm{access}}$ of delay to the victim;
- measurement under adversarial co-runners (stress tests), used as an empirical estimate, not a proof.

[Inference: the simple linear model above is a conservative bound for fair round-robin arbitration. Real controllers with reordering, banks, and row buffers need a more careful model, or measurement-based calibration of $d_{\mathrm{access}}$.]

**Worked example (arithmetic).** A task with $C^{\mathrm{iso}} = 400\ \mu s$ issues at most $A = 2000$ cache-missing memory accesses. On a 4-core platform with round-robin memory arbitration and $d_{\mathrm{access}} = 100$ ns:

$$I \le 2000 \times 3 \times 100\ \mathrm{ns} = 600\ \mu s$$

so $C^{\mathrm{multi}} = 400 + 600 = 1000\ \mu s$, a $2.5\times$ inflation. If the co-runners are bandwidth-regulated to a combined budget that adds at most 150 ns per access on average, $I \le 300\ \mu s$ and $C^{\mathrm{multi}} = 700\ \mu s$. The example shows why the choice of isolation mechanism changes the schedulability outcome. (All numbers illustrative.)

---

### Mitigating Interference

#### Cache partitioning

| Technique | Mechanism | Trade-off |
| --- | --- | --- |
| Page coloring (software) | The OS assigns physical pages so that different partitions map to disjoint cache sets (using address bits shared between the page number and the cache set index) | Needs OS or hypervisor control of physical memory; reduces usable memory flexibility; affects only physically indexed caches |
| Way partitioning (hardware) | Hardware assigns cache ways to cores or classes, as with Intel Cache Allocation Technology (CAT) via `resctrl` and some Arm MPAM implementations | Needs hardware support; coarse granularity (number of ways) |
| Cache locking | Pin critical lines in cache | Limited capacity, hardware-dependent |
| Scratchpad memory | Software-managed memory instead of cache | Predictable, needs programmer or compiler management |

Cache partitioning removes capacity and conflict interference in the LLC, but does **not** remove contention for LLC bandwidth, the interconnect, or DRAM.

#### Memory bandwidth regulation

| Technique | Mechanism |
| --- | --- |
| MemGuard-style software regulation | A per-core budget of memory transactions per regulation period (for example 1 ms), measured with a hardware performance counter that raises an interrupt on exhaustion; the core is throttled until the next period |
| Hardware memory bandwidth allocation | Intel Memory Bandwidth Allocation (MBA), Arm MPAM bandwidth controls, vendor QoS on the interconnect |
| Reservation-based memory access (for example PREM) | Programs are split into **memory phases** (prefetch data into the local cache or scratchpad) and **compute phases** (no main-memory access); memory phases are scheduled exclusively so only one core accesses main memory at a time |

**The PREM / 3-phase model.** The *Predictable Execution Model* splits each job into a *load* phase, an *execute* phase using only local data, and a *write-back* phase. A global schedule ensures memory phases do not overlap across cores, so interference during compute phases is zero by construction and during memory phases is controlled by the schedule. It needs program restructuring (manually or by compiler) and imposes scheduling complexity, but yields strong predictability [research maturity varies; industrial adoption is limited].

#### DRAM bank partitioning

Allocating different DRAM banks to different cores (via OS page allocation aware of the address-to-bank mapping, as in PALLOC-style approaches) removes bank conflicts and row-buffer interference between partitions, although channel and controller queueing still couple cores. It requires knowing or reverse-engineering the memory controller's address mapping [platform-specific].

#### Structural isolation

- **Core dedication:** run hard real-time tasks on dedicated cores, keep other cores idle or lightly loaded during critical phases. The **1-active-core** approach (only one core runs hard real-time work at a time, others suspended) eliminates interference at the price of throughput; it is the simplest sound option for the highest assurance levels.
- **Interrupt routing:** pin device interrupts away from real-time cores (`/proc/irq/*/smp_affinity`, `irqbalance` disabled for those IRQs).
- **DMA control:** use an IOMMU/SMMU to bound DMA bandwidth and address ranges, and schedule heavy DMA outside critical windows.
- **Hypervisor or separation-kernel partitioning:** static assignment of cores, memory, and devices to partitions (Jailhouse-style, ARINC 653 on multicore).
- **Heterogeneous design:** put safety functions on a separate microcontroller or lockstep core with private memory, avoiding shared-memory interference by construction.
- **Time-division memory access:** hardware TDMA arbitration (in some research and space-grade platforms) gives each core fixed memory slots, so interference is deterministic but throughput is lower.

#### Mitigation summary

| Interference channel | Mitigation |
| --- | --- |
| LLC capacity and conflicts | Page coloring, way partitioning (CAT, MPAM), core-local data |
| Memory bandwidth | Bandwidth regulation (MemGuard, MBA), PREM phases, TDMA arbitration |
| DRAM banks | Bank partitioning |
| Coherence and false sharing | Cache-line alignment and padding, per-core data, avoid shared writable lines |
| Interrupts | IRQ affinity, `isolcpus`, `nohz_full`, `rcu_nocbs` |
| DMA | IOMMU limits, scheduling DMA bursts |
| DVFS and thermal | Fixed frequency, thermal design margin |
| Everything | Dedicated core or separate safety MCU |

---

### Interference-Aware Schedulability Analysis

A defensible multicore argument composes three layers.

1. **Isolation WCET:** $C_i^{\mathrm{iso}}$ from static, hybrid, or conservative measurement-based analysis, on the target with a defined configuration.
2. **Interference bound:** $I_i$ from a model of the shared-resource arbitration and the bandwidth budgets (as above), or from adversarial measurement with margin.
3. **Scheduling analysis:** uniprocessor RTA (for partitioned) or a global test (for global), using the inflated WCET, with blocking terms, overheads, and CRPD/CRPMD:

$$R_i = \underbrace{C_i^{\mathrm{iso}} + I_i}_{C_i^{\mathrm{multi}}} + B_i^{\mathrm{local}} + B_i^{\mathrm{remote}} + \sum_{j \in \mathrm{hp}_p(i)} \left\lceil \frac{R_i + J_j}{T_j} \right\rceil C_j^{\mathrm{multi}}$$

where $\mathrm{hp}_p(i)$ is the set of higher-priority tasks on the same core $p$ (for the partitioned case), and $B^{\mathrm{remote}}$ captures blocking by tasks on other cores through global resources.

**Circularity.** The interference suffered by a task depends on how long its co-runners execute and when, which depends on their response times, which depend in turn on their own interference. Rigorous analyses (for example those of Altmeyer et al., "A generic and compositional framework for multicore response time analysis") treat this as a fixed-point problem across cores. The simpler and more conservative alternative assumes every other core generates worst-case interference throughout, which decouples the analyses at the cost of pessimism.

**Which tasks matter.** Interference analysis is crucial only for tasks whose WCET is sensitive to memory behavior. For a compute-bound inner loop that lives in L1 and touches little shared data, $I_i$ is small and a simple margin may suffice. For perception pipelines moving large buffers, $I_i$ can dominate.

---

### Mixed-Criticality on Multicore

Multicore integration of functions with different assurance levels demands that interference channels be identified, bounded, and shown not to violate freedom from interference. Certification guidance for avionics (CAST-32A and its successor AMC 20-193 and AC 20-193) frames the topic in terms of **interference channels** and requires evidence that interference is bounded and accounted for in WCET [check the current published versions of these documents for requirements]. A common architecture combines:

- partitioned scheduling with per-core mixed-criticality analysis (AMC or EDF-VD);
- cache partitioning and bandwidth regulation to bound cross-criticality interference;
- an **interference-aware mode switch**: when high-criticality tasks run in HI mode, the bandwidth budgets of low-criticality cores are reduced or the low-criticality cores are suspended;
- hardware monitors (performance counters) that detect when co-runners exceed their assumed behavior and trigger throttling.

---

### Linux Implementation Notes

The configuration below applies to a Linux system, such as `PREEMPT_RT`, used for soft or firm real-time robotics. Linux alone does not provide certification-grade interference bounds, so the results must be validated by measurement on the target. Details differ across kernel versions, and the commands should be adapted accordingly.

#### Partitioning with CPU affinity

```c
#define _GNU_SOURCE
#include <pthread.h>
#include <sched.h>
#include <stdio.h>
#include <stdlib.h>

/* Pin the calling thread to one core and give it a real-time priority. */
int pin_rt_thread(int cpu, int prio) {
    cpu_set_t set;
    CPU_ZERO(&set);
    CPU_SET(cpu, &set);
    int rc = pthread_setaffinity_np(pthread_self(), sizeof(set), &set);
    if (rc != 0) { fprintf(stderr, "setaffinity: %d\n", rc); return rc; }

    struct sched_param sp = { .sched_priority = prio };
    rc = pthread_setschedparam(pthread_self(), SCHED_FIFO, &sp);
    if (rc != 0) { fprintf(stderr, "setschedparam: %d\n", rc); return rc; }
    return 0;
}
```

For a partitioned design, create one thread per task, pin each to its assigned core, and use `SCHED_FIFO` priorities per the per-core analysis. Setting an explicit affinity gives partitioned behavior; leaving the default mask lets the kernel migrate threads (global behavior).

#### Isolating cores

```bash
# Kernel command line (example for a 4-core system, reserving cores 2-3):
#   isolcpus=domain,managed_irq,2-3 nohz_full=2-3 rcu_nocbs=2-3 irqaffinity=0-1
# (parameter names and supported flags vary by kernel version)

# Steer all device IRQs to housekeeping cores 0-1:
for f in /proc/irq/*/smp_affinity_list; do echo 0-1 | sudo tee "$f" >/dev/null 2>&1; done
```

#### `SCHED_DEADLINE` and cpusets

`SCHED_DEADLINE` implements EDF with a Constant Bandwidth Server and performs admission control. Under global scheduling (default affinity) it admits tasks against the *total* capacity of the root domain using a utilization test of the global-EDF style, which carries the Dhall-type limitations. To obtain **partitioned EDF**, create **disjoint cpusets** (with scheduler load balancing disabled at the root) and place each group of deadline tasks in its own cpuset, so each acts as an independent root domain with its own admission control [behavior and procedure depend on kernel version and cgroup configuration; consult the kernel's `sched-deadline` documentation].

#### Cache and bandwidth control with `resctrl`

On processors with Intel RDT (CAT, MBA) or Arm MPAM, Linux exposes controls through the `resctrl` filesystem:

```bash
sudo mount -t resctrl resctrl /sys/fs/resctrl
sudo mkdir /sys/fs/resctrl/rt_group
# Assign a subset of L3 ways and a memory-bandwidth percentage (platform-specific syntax)
echo "L3:0=00ff" | sudo tee /sys/fs/resctrl/rt_group/schemata   # example mask
echo <pid_or_tid> | sudo tee /sys/fs/resctrl/rt_group/tasks
```

The schemata syntax, number of ways, resource IDs, and MBA granularity vary by CPU model and kernel, so read the platform's documentation and the contents of `/sys/fs/resctrl/info` before configuring. Hardware allocation features reduce but do not eliminate interference, so measure the residual.

---

### Measuring Interference

Interference must be quantified on the target platform with adversarial and realistic co-runners.

**Method.**

1. **Baseline:** measure the victim task on an otherwise idle system, pinned to one core, with fixed frequency (execution time distribution and high-water mark).
2. **Add co-runners progressively:** run $1, 2, \dots, m-1$ aggressor processes on the other cores, pinned, using memory-stress workloads of increasing intensity (streaming reads, streaming writes, random access across large arrays, pointer chasing, cache-thrashing, bank-conflict patterns).
3. **Record the slowdown** $\sigma = t_{\mathrm{stress}} / t_{\mathrm{iso}}$ for each configuration, plus the full distribution.
4. **Repeat with mitigations on** (cache partitioning, bandwidth regulation) and compare.
5. **Use hardware performance counters** (LLC misses, memory bandwidth, bus cycles, stall cycles) to attribute the slowdown to a channel (`perf stat`, `perf record`, PMU events).

```bash
# Aggressor on cores 1-3: memory bandwidth stress
for c in 1 2 3; do
  taskset -c $c stress-ng --stream 1 --stream-ops 0 --timeout 600s &
done
# Victim pinned to core 0 under SCHED_FIFO, with counters:
sudo perf stat -e cycles,instructions,LLC-loads,LLC-load-misses \
     taskset -c 0 chrt -f 80 ./victim_benchmark
wait
```

**Interpreting results**

- Slowdown $\sigma \approx 1$ with strong stress indicates the victim is insensitive (compute-bound, cache-resident).
- Large $\sigma$ that is reduced sharply by cache partitioning points to LLC conflicts, whereas a large $\sigma$ that persists points to bandwidth or DRAM contention.
- Tail behavior matters: record the maximum and the high percentiles under stress, not only the mean.
- Results hold only for the stress patterns tried. Absence of observed interference does not prove its absence in the worst case, and the maximum observed under stress is a lower bound on the worst case.

**Interference-aware measurement harness (sketch)**

```c
#define _GNU_SOURCE
#include <sched.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <time.h>

#define SAMPLES 200000

extern void victim_job(void);

static inline uint64_t now_ns(void) {
    struct timespec ts;
    clock_gettime(CLOCK_MONOTONIC_RAW, &ts);
    return (uint64_t)ts.tv_sec * 1000000000ull + (uint64_t)ts.tv_nsec;
}

static int cmp(const void *a, const void *b) {
    uint64_t x = *(const uint64_t *)a, y = *(const uint64_t *)b;
    return (x > y) - (x < y);
}

int main(int argc, char **argv) {
    int cpu = (argc > 1) ? atoi(argv[1]) : 0;
    cpu_set_t set; CPU_ZERO(&set); CPU_SET(cpu, &set);
    if (sched_setaffinity(0, sizeof(set), &set) != 0) { perror("affinity"); return 1; }
    struct sched_param sp = { .sched_priority = 80 };
    if (sched_setscheduler(0, SCHED_FIFO, &sp) != 0) { perror("sched"); return 1; }

    static uint64_t t[SAMPLES];
    for (int i = 0; i < 1000; ++i) victim_job();            /* warm-up */
    for (int i = 0; i < SAMPLES; ++i) {
        uint64_t s = now_ns();
        victim_job();
        t[i] = now_ns() - s;
    }
    qsort(t, SAMPLES, sizeof t[0], cmp);
    printf("min=%llu p50=%llu p99=%llu p99.9=%llu max=%llu (ns)\n",
           (unsigned long long)t[0], (unsigned long long)t[SAMPLES / 2],
           (unsigned long long)t[SAMPLES * 99 / 100],
           (unsigned long long)t[SAMPLES * 999 / 1000],
           (unsigned long long)t[SAMPLES - 1]);
    return 0;
}
```

Run this once idle and once under each stress configuration, comparing the distributions. The harness measures only the victim; the aggressors are started separately, and the load must remain active for the entire run.

---

### Reference Implementation: Partitioning Tool

A compact first-fit-decreasing partitioner using exact response time analysis, with an inflation factor for interference.

```python
from dataclasses import dataclass
from math import ceil

@dataclass
class Task:
    name: str
    C: float      # isolation WCET
    T: float
    D: float

def inflate(task: Task, factor: float, extra: float = 0.0) -> float:
    """Interference-inflated WCET: C_multi = C_iso * factor + extra."""
    return task.C * factor + extra

def rta_ok(core_tasks, factor):
    """Exact RTA (RM by period, ties broken by name) on one core; True if all meet D."""
    order = sorted(core_tasks, key=lambda t: (t.T, t.name))
    for i, t in enumerate(order):
        c_i = inflate(t, factor)
        w = c_i
        while True:
            w_next = c_i + sum(
                ceil(w / h.T) * inflate(h, factor) for h in order[:i]
            )
            if w_next > t.D:
                return False
            if abs(w_next - w) < 1e-9:
                break
            w = w_next
    return True

def partition_ffd(tasks, m, factor=1.0):
    """First-fit-decreasing by utilization. Returns list of per-core task lists or None."""
    cores = [[] for _ in range(m)]
    for t in sorted(tasks, key=lambda x: x.C / x.T, reverse=True):
        for core in cores:
            if rta_ok(core + [t], factor):
                core.append(t)
                break
        else:
            return None            # no core can take this task
    return cores

if __name__ == "__main__":
    tasks = [
        Task("A", 4, 10, 10), Task("B", 3, 8, 8), Task("C", 6, 20, 20),
        Task("D", 5, 20, 20), Task("E", 2, 10, 10), Task("F", 1, 5, 5),
    ]
    for factor in (1.0, 1.15, 1.3):
        result = partition_ffd(tasks, m=2, factor=factor)
        print(f"interference factor {factor}:",
              "infeasible" if result is None
              else [[t.name for t in core] for core in result])
```

Sweeping the inflation factor shows how much interference the design tolerates before the partition becomes infeasible, which is a useful sensitivity measure. A production tool would add per-task interference terms (from access counts), blocking terms, overhead and CRPD, precedence and communication constraints, and a better objective (maximize minimum slack rather than first-fit).

---

### Case Study: Multicore Controller for a Mobile Manipulator

**Platform.** An application processor with four cores, shared L3 cache and a single memory controller, running Linux with `PREEMPT_RT`. A separate safety microcontroller handles the protective stop and torque limiting independently.

**Workload.**

| Function | Rate | Memory intensity | Criticality |
| --- | --- | --- | --- |
| Joint servo loop and EtherCAT master | 1 kHz | Low (state fits in L2) | HI |
| State estimator | 200 Hz | Low to moderate | Medium |
| Trajectory generator | 100 Hz | Moderate | Medium |
| Point cloud perception | 10 Hz | Very high (large buffers, streaming) | LO |
| Planning (search) | Variable | High, irregular | LO |
| Telemetry and logging | 10 Hz | Moderate, I/O | LO |

**Design decisions.**

1. **Partitioned scheduling.** Core 0: housekeeping (interrupts, logging, telemetry). Core 1: servo loop and EtherCAT master, exclusive. Core 2: estimator and trajectory generator. Core 3: perception and planning. Pinned threads, `SCHED_FIFO` with RTA-derived priorities on cores 1 and 2.
2. **Core and interrupt isolation.** Cores 1 and 2 isolated (`isolcpus`, `nohz_full`, `rcu_nocbs`). All device IRQs, including the NIC for non-real-time traffic, routed to core 0. The EtherCAT NIC interrupt, if used, is pinned to core 1.
3. **Cache partitioning.** Using hardware cache allocation (`resctrl`), the L3 ways are split: a dedicated slice for cores 1 and 2, the rest for cores 0 and 3. This removes LLC capacity interference from perception on the servo and estimator working sets.
4. **Bandwidth regulation.** The perception core is the dominant aggressor, so a memory-bandwidth cap is applied to core 3 (hardware MBA or a software regulator). The cap is chosen so that the measured worst-case slowdown of the servo and estimator under the cap stays within the interference margin used in the analysis.
5. **Mode-dependent throttling.** When the system enters its degraded mode (a servo overrun or a plausibility failure), perception and planning are paused or throttled harder, restoring isolation for the HI tasks.
6. **Communication.** Perception and planning publish through single-writer lock-free buffers. The estimator reads the latest snapshot and never blocks. There are no locks shared across cores in the real-time paths.
7. **Analysis.** Per-core exact RTA with $C^{\mathrm{multi}} = C^{\mathrm{iso}} \times \sigma_{\max} + \mathrm{margin}$, where $\sigma_{\max}$ is the worst slowdown measured with adversarial co-runners under the configured mitigations, rounded up with a safety factor.
8. **Validation.** Stress campaign: all aggressor patterns on cores 0 and 3 while measuring servo-loop jitter (software timestamps cross-checked with a GPIO and logic analyzer) over many hours, including thermal steady state. Regression test in nightly CI on target hardware with alerts on the maximum and p99.99.
9. **Residual risk.** Linux and the commodity SoC do not provide formal interference bounds. Therefore the safety function is **not** placed on this processor: the independent safety MCU is the final protection, and the application processor's timing is treated as a performance requirement, monitored at run time with a watchdog and a deadline-miss counter feeding the mode manager.

(All figures and structure are illustrative.)

---

### Comparison: Choosing an Approach

| Situation | Recommended approach |
| --- | --- |
| Hard real-time, certification required | Partitioned scheduling, per-core uniprocessor analysis, dedicated or isolated cores, hardware partitioning of cache and bandwidth, or 1-active-core |
| Hard real-time with a few heavy tasks | Partition heavy tasks to dedicated cores, run only light tasks globally if at all |
| Soft real-time, throughput matters, dynamic load | Global scheduling with admission control and measurement |
| Partitioning fragments capacity too much | Semi-partitioned (C=D splitting) if supported, or re-slice tasks and re-pack |
| Highly memory-intensive co-runners | Bandwidth regulation, PREM-style phases, or move them to a separate processor |
| Highest assurance levels | Separate safety microcontroller or lockstep cores with private memory |

```mermaid
flowchart TD
    A["Real-time task set on m cores"] --> B{"Hard guarantees and<br/>certification needed?"}
    B -->|Yes| C["Partitioned scheduling<br/>FFD with exact RTA"]
    B -->|No| D{"Dynamic load,<br/>soft deadlines?"}
    D -->|Yes| E["Global scheduling<br/>with admission control"]
    D -->|No| C
    C --> F{"Partition feasible<br/>with interference-inflated WCET?"}
    F -->|No| G["Semi-partitioned splitting,<br/>task slicing, or fewer cores in use"]
    F -->|Yes| H["Bound interference:<br/>cache partitioning, bandwidth regulation"]
    G --> H
    E --> H
    H --> I["Measure under adversarial co-runners"]
    I --> J{"Observed slowdown within<br/>analysis assumption?"}
    J -->|No| K["Strengthen isolation or revise inflation factor"]
    J -->|Yes| L["Deploy with runtime monitors and regression tests"]
    K --> H
```

---

### Common Pitfalls

- Reusing a **uniprocessor WCET** in a multicore analysis without an interference bound.
- Assuming that **partitioning removes interference**. It removes scheduling interaction, not contention for shared cache, memory, and interconnect.
- Measuring on an **idle** multicore system, then deploying with heavy co-runners.
- Applying **cache partitioning alone** and ignoring memory bandwidth and DRAM bank contention.
- Treating **global scheduling utilization bounds** as if they allowed $U_{sum}$ near $m$ with large individual tasks (Dhall's effect).
- Ignoring **migration costs** (cache and TLB reload) in global scheduling.
- **False sharing:** independent variables of different cores in the same cache line cause coherence traffic and unexplained slowdowns.
- Leaving **interrupts** on real-time cores, or leaving `irqbalance` active.
- Using **local priority inheritance** for a lock shared across cores and assuming bounded blocking.
- Forgetting the **spin time** of spin locks in the WCET of the spinning task.
- Allowing **DVFS, turbo, and thermal throttling** to vary execution speed between measurement and deployment.
- Trusting a published **sufficient test** without checking that its assumptions (implicit deadlines, independence, sustainability, carry-in treatment) match the system.
- Relying on a general-purpose OS as if it provided **certified isolation**.
- Not re-measuring after **firmware, kernel, or hardware revisions**, which can change arbitration and prefetching behavior.
- Neglecting the **heterogeneity** of GPUs, DMA engines, and accelerators as memory-bandwidth aggressors.

---

### Validation Practice

1. **Document the platform:** SoC part and revision, firmware, kernel and configuration, boot parameters, cache and bandwidth allocation, frequency and thermal settings.
2. **Isolation WCETs:** derived per task with a stated method (static, hybrid, or measurement with margin).
3. **Interference characterization:** adversarial stress campaigns per channel, with counter-based attribution; record slowdown factors and tails.
4. **Per-core and global analysis:** run the chosen schedulability analysis with inflated WCETs, blocking, overheads, and CRPD/CRPMD, and keep the slack figures.
5. **Fault injection:** run a misbehaving co-runner (runaway memory writer, interrupt storm, DMA flood) and confirm that the isolation mechanisms keep the protected tasks within their bounds.
6. **On-target timing measurement:** latency and jitter of critical tasks under worst-case co-runner load and thermal steady state, cross-checked with an external instrument.
7. **Runtime monitoring:** execution-time monitors, deadline-miss counters, and performance-counter-based detection of aggressor overuse, with a defined degraded-mode response.
8. **Change control:** re-run the full analysis and stress tests after any change of code, compiler, kernel, hypervisor configuration, memory map, or hardware.

---

**Conclusion**

Multicore processors give real-time systems more compute at the price of two difficulties that uniprocessor theory never had to face. On the scheduling side, global algorithms lack a critical instant, suffer Dhall's effect, and have only pessimistic sufficient tests, while partitioning trades flexibility for the reuse of exact uniprocessor analysis and a bin-packing problem; semi-partitioning recovers some of the lost capacity. On the hardware side, shared caches, interconnects, memory controllers, and DRAM make every task's execution time depend on its neighbors, so the WCET fed to the analysis is only meaningful under a bounded-interference assumption. In robotics and automation, the defensible practice is partitioned scheduling with per-core response time analysis, strict core, interrupt, and DMA isolation, hardware or software partitioning of cache and memory bandwidth, interference-inflated WCETs validated by adversarial measurement, lock-free communication across cores, run-time monitoring with a defined degraded mode, and, for the highest assurance levels, a physically separate safety processor.

**Related Topics**

- Response Time and Schedulability Analysis, including carry-in and global tests
- Worst Case Execution Time Analysis under shared-resource interference
- Priority Inversion and Resource Sharing Protocols, multiprocessor locking (MPCP, MSRP, FMLP, OMLP, MrsP)
- Mixed Criticality Systems on multicore platforms
- Cache partitioning and memory bandwidth regulation (Intel RDT, Arm MPAM, MemGuard)
- Predictable Execution Model (PREM) and memory-phase scheduling
- Cache-related preemption and migration delay analysis
- Jitter and Latency Measurement under multicore load
- Hypervisors and separation kernels for multicore (Jailhouse, Xen, seL4)
- Heterogeneous platforms: GPU and accelerator interference
- Time-Triggered Architectures on multicore and multicore ARINC 653
- DRAM controller design and predictable memory (PRET, Bank Privatization)
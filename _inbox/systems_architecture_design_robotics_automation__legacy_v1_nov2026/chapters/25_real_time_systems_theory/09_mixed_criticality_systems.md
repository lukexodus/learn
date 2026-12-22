## Mixed Criticality Systems


### Overview

A **mixed-criticality system (MCS)** hosts functions of different **criticality levels** on one shared computing platform. Criticality expresses the consequence of a failure: a missed deadline in a safety monitor can injure a person, while a missed deadline in a telemetry uploader costs only some data quality. Integrating such functions on one processor (instead of one box per function) reduces weight, wiring, power, and cost, which is why MCS is central to modern robotics, automotive, avionics, and industrial automation.

Integration creates two linked problems:

1. **Isolation:** a fault or timing overrun in a low-criticality function must not compromise a high-criticality one. This covers time, space (memory), and resources (devices, buses, locks).
2. **Efficiency:** if every function is provisioned for its most pessimistic execution time, the platform is mostly idle in normal operation. MCS scheduling theory tries to guarantee high-criticality work under pessimistic assumptions while still using the processor well under realistic ones.

This reference covers:

- the meaning of criticality and the standards that define it;
- the Vestal task model and its notion of correctness;
- fixed-priority algorithms (SMC, AMC-rtb, AMC-max) with worked analysis;
- EDF-based algorithms (EDF-VD);
- mode-change design, degraded service, and recovery;
- temporal, spatial, and resource isolation mechanisms (budget enforcement, partitioning hypervisors, cache and bandwidth control);
- multicore and architectural considerations;
- a worked example, a reference implementation, and a robotics case study;
- common pitfalls and verification practice.

**Key Points**

- "Criticality" is a **safety-assurance concept**, not the same as priority or importance. A high-criticality task may have low priority, and the reverse.
- Isolation, not scheduling cleverness alone, is what protects high-criticality functions in practice. The scheduling theory presumes enforced budgets.
- Different assurance levels use different WCET estimates for the same code: higher-criticality tasks are certified with more pessimistic ones.
- A mode switch is a safety-relevant event. Its triggering, its effect on every task, and its recovery must be designed explicitly.

---

### Criticality: Concepts and Standards

#### Criticality versus priority versus importance

| Concept | Meaning | Assigned by |
| --- | --- | --- |
| Priority | Scheduler ordering of ready jobs | Scheduling design (RM, DM, EDF) |
| Importance / utility | Business or mission value of a function | Product requirements |
| Criticality | Required assurance level, derived from the severity of failure consequences | Safety analysis (hazard analysis, risk assessment) |

A safety monitor might run at a long period (and therefore a low rate-monotonic priority) yet be the most critical function in the system. This mismatch is the origin of the problem: priority-driven schedulers do not know about criticality, so an overrun in a high-priority, low-criticality task can starve a low-priority, high-criticality task.

#### Assurance levels in common standards

| Domain | Standard | Levels (lowest to highest assurance) |
| --- | --- | --- |
| Avionics software | DO-178C | DAL E, D, C, B, A |
| Automotive | ISO 26262 | QM, ASIL A, B, C, D |
| Industrial / generic | IEC 61508 | SIL 1, 2, 3, 4 |
| Railway | EN 50128 / EN 50657 | SIL 0 to 4 |
| Machinery safety | ISO 13849 | Performance Level a to e |

Mapping between the schemes is not exact and should not be assumed. For robotics, ISO 10218 (industrial robots) and ISO 13849 / IEC 62061 (functional safety of machinery controls) typically define the required performance for safety functions such as protective stops and speed-and-separation monitoring. Check the current edition of each standard for the exact requirements.

#### Freedom from interference

ISO 26262 and similar standards require **freedom from interference** between elements of different assurance levels sharing resources, unless all elements are developed to the highest level present. In practice, it means demonstrating that lower-assurance software cannot corrupt the **memory**, **timing**, or **exchange of information** of higher-assurance software. Mixed-criticality design is largely the engineering of this argument.

---

### The Vestal Model

Vestal (2007) observed that the more critical a function is, the more conservative its WCET estimate must be during certification, and that the certification authority and the system designer hold different views of the same code.

#### Task parameters

A dual-criticality system has levels LO and HI. Each task $\tau_i$ has:

| Symbol | Meaning |
| --- | --- |
| $L_i \in \{\mathrm{LO}, \mathrm{HI}\}$ | Criticality level of the task |
| $T_i$, $D_i$ | Period (or minimum inter-arrival time) and relative deadline |
| $C_i(\mathrm{LO})$ | WCET estimate used by the system designer (optimistic, for example measurement-based) |
| $C_i(\mathrm{HI})$ | WCET estimate used by the certification authority (pessimistic, for example from a safe static analysis), with $C_i(\mathrm{HI}) \ge C_i(\mathrm{LO})$ |

For a LO-criticality task, only $C_i(\mathrm{LO})$ is defined (or $C_i(\mathrm{HI}) = C_i(\mathrm{LO})$), since it is not certified at the higher level. The model generalizes to $K$ levels with $C_i(1) \le C_i(2) \le \dots \le C_i(L_i)$.

#### Operating modes

The system starts in **LO mode**. If any job executes for more than its $C_i(\mathrm{LO})$ without signaling completion, the system switches to **HI mode**. In HI mode:

- HI-criticality jobs must still meet their deadlines, assuming they may run up to $C_i(\mathrm{HI})$.
- LO-criticality jobs may be **dropped, suspended, or degraded** (the classic model abandons them entirely).

#### Correctness criteria

A mixed-criticality schedule is **correct** if:

1. in LO mode (all jobs behave within their $C_i(\mathrm{LO})$), **all** tasks meet their deadlines;
2. if any job exceeds its LO budget (the behavior is HI), **all HI-criticality tasks** still meet their deadlines.

No guarantee is given to LO tasks after the switch in the classic model. This is the key insight: under HI-mode assumptions the system need not guarantee everything, so total resource demand under pessimistic assumptions can exceed what would be needed if all tasks were treated equally.

```mermaid
stateDiagram-v2
    [*] --> LO_mode
    LO_mode --> HI_mode: A job exceeds C(LO) without completing
    HI_mode --> LO_mode: Idle instant reached, recovery policy allows return
    HI_mode: HI mode<br/>HI tasks guaranteed with C(HI)<br/>LO tasks dropped or degraded
    LO_mode: LO mode<br/>All tasks guaranteed with C(LO)
```

#### Why not just use ordinary scheduling?

If every task were provisioned with its $C_i(\mathrm{HI})$, ordinary schedulability analysis would be sound but wasteful. If every task were provisioned with $C_i(\mathrm{LO})$, a HI-task overrun could cause missed deadlines for HI tasks. Rate-monotonic or deadline-monotonic priorities by themselves can fail even when a correct mixed-criticality schedule exists, and so can plain criticality-monotonic priorities (HI tasks always above LO tasks), which waste capacity. Dedicated MCS algorithms resolve this.

---

### Fixed-Priority Mixed-Criticality Scheduling

#### Static Mixed Criticality (SMC)

SMC (Baruah, Burns, Davis, 2011) keeps one fixed priority per task and uses **budget enforcement**: each job is allowed to run for at most $C_i(L_i)$... precisely, a job of a task is prevented from executing beyond its budget at the level of the **current system criticality**. A LO task that exceeds $C_i(\mathrm{LO})$ is simply stopped, so it cannot harm HI tasks. HI-task overruns beyond $C_i(\mathrm{LO})$ are tolerated up to $C_i(\mathrm{HI})$.

The SMC response time of task $\tau_i$ uses, for each higher-priority task $\tau_j$, the WCET at the **lower of** the two criticalities, $\min(L_i, L_j)$:

$$R_i = C_i(L_i) + \sum_{j \in \mathrm{hp}(i)} \left\lceil \frac{R_i}{T_j} \right\rceil C_j\big(\min(L_i, L_j)\big)$$

Intuition: when analyzing a LO task $\tau_i$, a HI task $\tau_j$ is charged only $C_j(\mathrm{LO})$, because beyond that budget the system is in HI mode and $\tau_i$ is not guaranteed anyway. When analyzing a HI task, every higher-priority LO task is charged $C_j(\mathrm{LO})$ because its budget is enforced.

SMC is simple and does not need a mode-change protocol for the analysis, but it is **pessimistic** because the analysis is not aware of the point at which the mode switch happens.

#### Adaptive Mixed Criticality (AMC)

AMC (Baruah, Burns, Davis, 2011) uses an explicit **mode switch**: when any job overruns its LO budget, all LO tasks are **abandoned** (jobs in progress are stopped and no new LO jobs are released), and the system continues in HI mode with HI tasks running up to $C_i(\mathrm{HI})$. AMC dominates SMC in schedulability and typically accepts many more task sets. Two sufficient (not exact) analyses are widely used.

**Notation:** $\mathrm{hp}_{\mathrm{HI}}(i)$ and $\mathrm{hp}_{\mathrm{LO}}(i)$ are the higher-priority HI and LO tasks. $\mathrm{hp}(i)$ is their union.

**LO-mode check** (for all tasks): ordinary response time analysis with LO budgets:

$$R_i^{\mathrm{LO}} = C_i(\mathrm{LO}) + \sum_{j \in \mathrm{hp}(i)} \left\lceil \frac{R_i^{\mathrm{LO}}}{T_j} \right\rceil C_j(\mathrm{LO}) \le D_i$$

**HI-mode check** (for HI tasks only), steady-state HI behavior, ignoring the switch instant:

$$R_i^{\mathrm{HI}} = C_i(\mathrm{HI}) + \sum_{j \in \mathrm{hp}_{\mathrm{HI}}(i)} \left\lceil \frac{R_i^{\mathrm{HI}}}{T_j} \right\rceil C_j(\mathrm{HI})$$

**Mode-switch check, AMC-rtb** (response time bound): a HI task $\tau_i$ suffers interference during the transition from LO tasks only up to the time $R_i^{\mathrm{LO}}$ (after that, the system is certainly in HI mode, in the worst case):

$$R_i^{*} = C_i(\mathrm{HI}) + \sum_{j \in \mathrm{hp}_{\mathrm{HI}}(i)} \left\lceil \frac{R_i^{*}}{T_j} \right\rceil C_j(\mathrm{HI}) + \sum_{k \in \mathrm{hp}_{\mathrm{LO}}(i)} \left\lceil \frac{R_i^{\mathrm{LO}}}{T_k} \right\rceil C_k(\mathrm{LO})$$

The LO-task term is a **constant** (fixed by the LO-mode response time), not a function of $R_i^{*}$, which is the source of the improvement over SMC. The set is AMC-rtb schedulable if $R_i^{*} \le D_i$ for every HI task and $R_i^{\mathrm{LO}} \le D_i$ for every task.

**AMC-max** tightens this by considering every possible mode-switch instant $s \in [0, R_i^{\mathrm{LO}}]$ and taking the worst case. For a given $s$, the interference from higher-priority HI tasks is split between jobs released before $s$ (budget $C_j(\mathrm{LO})$ or $C_j(\mathrm{HI})$ depending on how many may complete in LO mode) and after $s$ (budget $C_j(\mathrm{HI})$), while LO tasks contribute only up to $s$. Only a finite set of values of $s$ (release instants of LO tasks) must be checked. AMC-max is more precise than AMC-rtb but costlier to compute. Consult Baruah et al. (2011) for the full formulation [Unverified: details of the exact bookkeeping of the $M(s,t)$ term should be taken from the original paper rather than reconstructed].

#### Priority assignment

Deadline-monotonic assignment is **not** optimal for AMC. **Audsley's Optimal Priority Assignment (OPA)** is optimal for AMC-rtb and AMC-max, because the analysis of a task depends only on the *set* of higher-priority tasks, not on their relative order. Starting from the lowest priority level, find a task that is schedulable there, assign it, and repeat.

---

### Worked Example: AMC-rtb

Four tasks (time units arbitrary, implicit deadlines). Priorities are given by an OPA-style order from highest to lowest.

| Task | Level | $T = D$ | $C(\mathrm{LO})$ | $C(\mathrm{HI})$ |
| --- | --- | --- | --- | --- |
| $\tau_1$ | LO | 10 | 2 | 2 |
| $\tau_2$ | HI | 20 | 3 | 6 |
| $\tau_3$ | LO | 40 | 8 | 8 |
| $\tau_4$ | HI | 80 | 10 | 20 |

**LO-mode response times** (all tasks, LO budgets):

- $R_1^{\mathrm{LO}} = 2$.
- $R_2^{\mathrm{LO}}$: $3 \to 3 + \lceil 3/10 \rceil \cdot 2 = 5 \to 3 + \lceil 5/10 \rceil \cdot 2 = 5$. So $R_2^{\mathrm{LO}} = 5 \le 20$.
- $R_3^{\mathrm{LO}}$: $8 \to 8 + \lceil 8/10 \rceil \cdot 2 + \lceil 8/20 \rceil \cdot 3 = 13 \to 8 + \lceil 13/10 \rceil \cdot 2 + \lceil 13/20 \rceil \cdot 3 = 15 \to 8 + \lceil 15/10 \rceil \cdot 2 + \lceil 15/20 \rceil \cdot 3 = 15$. So $R_3^{\mathrm{LO}} = 15 \le 40$.
- $R_4^{\mathrm{LO}}$: $10 \to 10 + 2 + 3 + 8 = 23 \to 10 + \lceil 23/10 \rceil \cdot 2 + \lceil 23/20 \rceil \cdot 3 + \lceil 23/40 \rceil \cdot 8 = 10 + 6 + 6 + 8 = 30 \to 10 + \lceil 30/10 \rceil \cdot 2 + \lceil 30/20 \rceil \cdot 3 + \lceil 30/40 \rceil \cdot 8 = 10 + 6 + 6 + 8 = 30$. So $R_4^{\mathrm{LO}} = 30 \le 80$.

**Mode-switch check for HI tasks (AMC-rtb):**

- $\tau_2$ (HI): $\mathrm{hp}_{\mathrm{HI}} = \varnothing$, $\mathrm{hp}_{\mathrm{LO}} = \{\tau_1\}$, with $R_2^{\mathrm{LO}} = 5$:
  $R_2^{*} = 6 + \lceil 5/10 \rceil \cdot 2 = 8 \le 20$.
- $\tau_4$ (HI): $\mathrm{hp}_{\mathrm{HI}} = \{\tau_2\}$, $\mathrm{hp}_{\mathrm{LO}} = \{\tau_1, \tau_3\}$, with $R_4^{\mathrm{LO}} = 30$. The LO-task contribution is fixed:
  $\lceil 30/10 \rceil \cdot 2 + \lceil 30/40 \rceil \cdot 8 = 6 + 8 = 14$.
  Iterate: $w = 20 + 14 = 34 \to 20 + \lceil 34/20 \rceil \cdot 6 + 14 = 20 + 12 + 14 = 46 \to 20 + \lceil 46/20 \rceil \cdot 6 + 14 = 20 + 18 + 14 = 52 \to 20 + \lceil 52/20 \rceil \cdot 6 + 14 = 52$. So $R_4^{*} = 52 \le 80$.

All checks pass, so the set is AMC-rtb schedulable. A plain criticality-agnostic test using $C(\mathrm{HI})$ for everything would charge the LO tasks too, but with $U^{\mathrm{HI}}$ for HI tasks already $6/20 + 20/80 = 0.55$ plus $0.2 + 0.2$ from LO tasks, utilization would be $0.95$, leaving little margin. The mixed-criticality analysis shows that both modes are comfortably schedulable.

---

### EDF-Based Mixed-Criticality Scheduling

#### EDF-VD (EDF with Virtual Deadlines)

EDF-VD (Baruah et al., 2012) handles dual-criticality implicit-deadline sporadic tasks. In **LO mode**, HI tasks are scheduled with **shortened virtual deadlines** $x\,T_i$ (with $0 < x \le 1$), which forces them to finish earlier and leaves slack for a possible overrun. After a **mode switch to HI mode**, the virtual deadlines are dropped and the HI tasks revert to their real deadlines, with LO tasks discarded.

Define the utilizations:

$$U_{\mathrm{LO}}^{\mathrm{LO}} = \sum_{L_i = \mathrm{LO}} \frac{C_i(\mathrm{LO})}{T_i}, \quad U_{\mathrm{HI}}^{\mathrm{LO}} = \sum_{L_i = \mathrm{HI}} \frac{C_i(\mathrm{LO})}{T_i}, \quad U_{\mathrm{HI}}^{\mathrm{HI}} = \sum_{L_i = \mathrm{HI}} \frac{C_i(\mathrm{HI})}{T_i}$$

The scaling factor is chosen as

$$x = \frac{U_{\mathrm{HI}}^{\mathrm{LO}}}{1 - U_{\mathrm{LO}}^{\mathrm{LO}}}$$

and the set is EDF-VD schedulable (sufficient condition) if

$$x\, U_{\mathrm{LO}}^{\mathrm{LO}} + U_{\mathrm{HI}}^{\mathrm{HI}} \le 1 - U_{\mathrm{LO}}^{\mathrm{LO}}\cdot 0 \;\;\Longleftrightarrow\;\; x\,U_{\mathrm{LO}}^{\mathrm{LO}} + U_{\mathrm{HI}}^{\mathrm{HI}} \le 1 \quad\text{with } x \text{ as above}$$

A common equivalent presentation is: if $U_{\mathrm{LO}}^{\mathrm{LO}} + U_{\mathrm{HI}}^{\mathrm{LO}} \le 1$ and $U_{\mathrm{HI}}^{\mathrm{HI}} \le 1$, check whether $x\,U_{\mathrm{LO}}^{\mathrm{LO}} + U_{\mathrm{HI}}^{\mathrm{HI}} \le 1$ for the $x$ above. If that holds, use virtual deadlines $x T_i$ for HI tasks in LO mode. [Inference: the exact form of the sufficient condition differs slightly between papers and variants, so verify against the specific EDF-VD formulation you adopt.] EDF-VD has a proven **speedup factor of 4/3**, meaning any dual-criticality instance schedulable by an optimal clairvoyant algorithm on a unit-speed processor is schedulable by EDF-VD on a processor running $4/3$ times as fast.

##### Worked example: EDF-VD

| Task | Level | $T$ | $C(\mathrm{LO})$ | $C(\mathrm{HI})$ |
| --- | --- | --- | --- | --- |
| $\tau_a$ | LO | 10 | 2 | 2 |
| $\tau_b$ | HI | 20 | 4 | 8 |
| $\tau_c$ | HI | 50 | 5 | 15 |

- $U_{\mathrm{LO}}^{\mathrm{LO}} = 0.2$.
- $U_{\mathrm{HI}}^{\mathrm{LO}} = 4/20 + 5/50 = 0.3$.
- $U_{\mathrm{HI}}^{\mathrm{HI}} = 8/20 + 15/50 = 0.7$.
- $x = 0.3 / (1 - 0.2) = 0.375$.
- Check: $x\,U_{\mathrm{LO}}^{\mathrm{LO}} + U_{\mathrm{HI}}^{\mathrm{HI}} = 0.375 \cdot 0.2 + 0.7 = 0.775 \le 1$.

The set passes. In LO mode the virtual deadlines are $0.375 \cdot 20 = 7.5$ for $\tau_b$ and $0.375 \cdot 50 = 18.75$ for $\tau_c$. Both HI tasks are forced to finish early in LO mode, leaving headroom to absorb a HI-budget overrun.

#### Other approaches

- **Demand-bound-function-based tests** for EDF with per-task virtual deadlines (for example Ekberg and Yi) give tighter analysis than the utilization-based EDF-VD condition, at the cost of more computation.
- **Slack-based and server-based approaches** run LO tasks in the slack left by HI tasks, or inside a reservation (such as a Constant Bandwidth Server) sized for LO-mode needs.

---

### Beyond Dropping: Graceful Degradation

Abandoning all LO tasks at a mode switch is unacceptable when LO functions still matter (a navigation task may not be safety-certified but is needed to bring the robot home). Alternatives:

| Strategy | Description | Notes |
| --- | --- | --- |
| Period elongation | LO tasks continue with a longer period $T_i' > T_i$ in HI mode | Used in the "imprecise" and elastic task models |
| Budget reduction | LO tasks continue with a reduced budget (a lower-quality computation) | Requires an application-level degraded algorithm |
| Selective dropping | Drop LO tasks in increasing order of importance until HI mode is schedulable | Needs an importance ranking in addition to criticality |
| Guaranteed minimum service | Specify a minimum service level for LO tasks in HI mode and include it in the analysis | Research extensions of AMC and EDF-VD exist for this, such as adaptive and "service-guaranteed" variants |
| Deferred execution | Suspend LO tasks and resume them after returning to LO mode | Needs state management and bounded recovery |

**Key Points**

- Degraded service must be part of the schedulability argument, not an afterthought, because it changes the HI-mode demand.
- State consistency matters: aborting a LO job in the middle of updating shared data or hardware can leave an inconsistent state that later breaks a HI task. Abort points must be designed.

---

### Mode Changes: Triggers, Protocol, Recovery

#### Triggering a mode switch

| Trigger | Mechanism | Remarks |
| --- | --- | --- |
| Budget overrun | A per-job execution-time timer (budget timer) fires when a HI job exceeds $C_i(\mathrm{LO})$ | The model's native trigger |
| Deadline-miss detection | A watchdog notices that a HI job is late | Reactive, later than the budget trigger |
| Fault detection | A built-in test, sensor plausibility check, or redundancy mismatch signals a fault | A system-level trigger, not directly timing |
| Operational request | The supervisor commands a degraded or safe mode | Part of the system state machine |

#### The mode-change protocol

A mode change has to define:

1. **What happens to jobs in progress** (continue, abort, or run to a safe point).
2. **What happens to jobs released during the change** (admit, delay, or discard).
3. **How resources are handled**: locks held by aborted tasks must be released consistently, and priority ceilings may change.
4. **How long the transition may take.** The analysis must cover the transition itself, which is the purpose of the AMC mode-switch check above.

#### Recovery to LO mode

AMC's simplest rule: when the processor reaches an **idle instant** (no HI-criticality job pending), the system may return to LO mode, because no overrun can still be in progress. In practice the rule is refined:

- require the processor to be idle for a minimum time, or wait for a hyperperiod boundary;
- require an operator or supervisor action after safety-relevant events;
- limit the **number of mode switches** per time window (a task that repeatedly overruns indicates a fault, not a transient).

Repeated oscillation between modes can starve LO tasks even when HI-mode demand is only occasionally triggered. A rate limit with a latched degraded state is common.

---

### Isolation Mechanisms

The theory of MCS rests on an enforcement mechanism that keeps misbehaving tasks within their assumed bounds. Without enforcement, a LO task that runs forever can defeat any analysis.

```mermaid
flowchart TD
    A["Mixed-criticality platform"] --> B["Temporal isolation"]
    A --> C["Spatial isolation"]
    A --> D["Resource isolation"]
    B --> B1["Budget enforcement<br/>execution-time timers, server reservations"]
    B --> B2["Time partitioning<br/>fixed major frame, windows per partition"]
    C --> C1["MMU or MPU<br/>separate address spaces"]
    C --> C2["Hypervisor or separation kernel<br/>partitions"]
    D --> D1["Locks with ceiling protocols<br/>bounded blocking"]
    D --> D2["Cache partitioning and<br/>memory bandwidth regulation"]
    D --> D3["Device and interrupt assignment<br/>IOMMU, interrupt routing"]
```

#### Temporal isolation

| Mechanism | How it works | Typical platforms |
| --- | --- | --- |
| Execution-time budget enforcement | A timer interrupt stops or demotes a task that exhausts its budget | AUTOSAR OS timing protection, POSIX `CLOCK_THREAD_CPUTIME_ID` timers, many RTOS kernels |
| Reservation servers (Constant Bandwidth Server, sporadic server, deferrable server) | Each task or group gets a budget $Q$ every period $P$ and cannot exceed its bandwidth | Linux `SCHED_DEADLINE`, RTOS server implementations |
| Time partitioning (ARINC 653 style) | Time is split into a repeating major frame of fixed windows, one per partition | ARINC 653 avionics operating systems, partitioning hypervisors |
| Time-triggered scheduling | A static table defines when each task runs | Time-triggered architectures, some automotive and railway systems |

Reservation servers provide isolation by construction: if a task misbehaves, only its own server's bandwidth is consumed. Linux `SCHED_DEADLINE` implements EDF with a Constant Bandwidth Server and admission control, but whether it meets a given safety integrity requirement depends on the certification evidence for the kernel in use, which a general-purpose kernel does not provide by default.

#### Spatial isolation

- **MMU-based process separation** on application processors, **MPU-based** regions on microcontrollers.
- **Separation kernels and partitioning hypervisors** (for example in the style of ARINC 653 and MILS) restrict each partition to its own memory and devices.
- **Hypervisors for mixed workloads** (for example Jailhouse-style static partitioning, Xen, or commercial safety hypervisors) run a general-purpose OS (with perception or UI) next to an RTOS (with the control loop) on separate cores or time slices.
- **Formally verified microkernels** such as seL4 provide proofs of isolation properties for the kernel, which is attractive as a foundation for MCS [verify the scope of the proofs for the configuration and platform in use].

#### Resource isolation

- **Locks:** use ceiling or SRP-style protocols so that a LO task holding a lock cannot block a HI task for longer than the critical-section bound. Never let a HI task wait on a lock held by an unbounded LO critical section. Better: avoid sharing across criticality boundaries and use one-way, bounded communication (see below).
- **Caches and memory bandwidth:** the shared last-level cache and the DRAM controller are the dominant sources of cross-criticality interference on multicore processors. Cache coloring or hardware cache partitioning and per-core memory bandwidth regulation convert unbounded interference into bounded interference.
- **Devices and interrupts:** assign devices to partitions, use an IOMMU/SMMU to constrain DMA, and route interrupts only to the cores that own them.

#### Safe communication across criticality levels

Information flow from LO to HI is dangerous: a HI function must never trust or block on LO data. Design rules:

1. **Wait-free or lock-free single-writer channels** (for example a triple buffer or an SPSC ring) so neither side can block the other.
2. **Treat LO output as untrusted input** at the HI side: range-check, sanity-check, apply a timeout, and fall back to a safe default when data is stale or implausible.
3. **Make HI-to-LO flow one way** where possible (for example HI publishes state for a LO logger).
4. **Use a safety monitor ("safety shell" or "monitor-actuator pattern")**: a small, simple, HI-criticality component checks the output of a complex LO function and clamps or overrides it, so the complex function need not be certified at the high level.

---

### Multicore and Architectural Considerations

Multicore processors complicate MCS substantially, because interference between cores undermines the WCET values on which the model depends.

| Challenge | Consequence | Mitigation |
| --- | --- | --- |
| Shared cache and memory contention | WCET depends on co-runners of arbitrary criticality | Cache and bandwidth partitioning, WCET analysis under bounded interference |
| Unbounded interference channels | A LO core can slow down a HI core arbitrarily | Hardware QoS features, regulators, or limit LO activity during critical phases |
| Global scheduling across cores | Migration and priority interactions complicate analysis | Partitioned scheduling with per-core MCS analysis |
| Cross-core locking | Remote blocking | Multiprocessor protocols (see Priority Inversion topic), avoid global resources |
| Interrupt routing | Shared interrupt lines let a LO device disturb HI cores | Interrupt affinity and dedicated cores |

**Partitioned versus global.** The mainstream approach is **partitioned** scheduling: assign tasks to cores (a bin-packing problem with criticality-aware heuristics), then analyze each core with AMC or EDF-VD. Global multiprocessor MCS algorithms exist in the research literature, but their analyses are more pessimistic and the interference model is harder to certify.

**Core-level segregation.** A frequent industrial pattern is to dedicate cores (or a dedicated safety microcontroller) to the HI-criticality functions and run LO functions on other cores, limiting the interference channels to memory and interconnect and then bounding those explicitly.

**Heterogeneous architectures.** Many robotics platforms combine a safety microcontroller (lockstep cores) for the protective functions with an application processor or GPU for perception and planning. The architectural boundary then provides strong isolation, and only a narrow, well-defined interface (a heartbeat, a command with timeout, a watchdog) crosses it.

---

### Reference Implementation: Budget Enforcement and AMC Mode Switch

The following illustrative Linux-style sketch shows the core logic of a mode manager with per-task LO budgets, a mode switch on HI-task overrun, and dropping of LO tasks. It is a teaching sketch: a certified implementation requires a kernel with real budget-enforcement support, careful handling of in-flight jobs, and verification.

```c
#define _GNU_SOURCE
#include <pthread.h>
#include <stdatomic.h>
#include <stdbool.h>
#include <stdint.h>
#include <stdio.h>
#include <time.h>

typedef enum { CRIT_LO = 0, CRIT_HI = 1 } Criticality;
typedef enum { MODE_LO = 0, MODE_HI = 1 } SystemMode;

typedef struct {
    const char  *name;
    Criticality  level;
    uint64_t     period_ns;
    uint64_t     c_lo_ns;       /* optimistic budget  */
    uint64_t     c_hi_ns;       /* pessimistic budget */
    void       (*job)(void);    /* one job of the task; must poll should_abort() */
} MCTask;

static _Atomic SystemMode g_mode = MODE_LO;

static inline uint64_t now_ns(void) {
    struct timespec ts;
    clock_gettime(CLOCK_MONOTONIC_RAW, &ts);
    return (uint64_t)ts.tv_sec * 1000000000ull + (uint64_t)ts.tv_nsec;
}

/* Called by the budget monitor when a job of 't' has consumed its LO budget
 * without completing. Only a HI-task overrun triggers a mode switch; a LO-task
 * overrun is simply stopped (budget enforcement). */
void on_budget_exhausted(const MCTask *t, bool *abort_this_job) {
    if (t->level == CRIT_LO) {
        *abort_this_job = true;          /* temporal isolation: LO cannot overrun */
        return;
    }
    /* HI task exceeded C(LO): enter HI mode, let it run up to C(HI) */
    SystemMode expected = MODE_LO;
    if (atomic_compare_exchange_strong(&g_mode, &expected, MODE_HI)) {
        fprintf(stderr, "[mode] LO -> HI triggered by %s\n", t->name);
        /* application hook: stop or degrade LO tasks, log the event */
    }
    *abort_this_job = false;
}

/* Release gate: decides whether a new job may be released in the current mode. */
bool may_release(const MCTask *t) {
    if (atomic_load(&g_mode) == MODE_HI && t->level == CRIT_LO) {
        return false;                    /* classic AMC: LO tasks abandoned */
    }
    return true;
}

/* Effective budget for the current mode. */
uint64_t current_budget_ns(const MCTask *t) {
    return (atomic_load(&g_mode) == MODE_HI && t->level == CRIT_HI)
           ? t->c_hi_ns : t->c_lo_ns;
}

/* Recovery policy (illustrative): return to LO mode only at an idle instant,
 * after a minimum quiet time, and only a bounded number of times per window. */
void try_recover(bool processor_idle, uint64_t quiet_ns, uint64_t min_quiet_ns,
                 int switches_in_window, int max_switches) {
    if (atomic_load(&g_mode) == MODE_HI && processor_idle &&
        quiet_ns >= min_quiet_ns && switches_in_window < max_switches) {
        atomic_store(&g_mode, MODE_LO);
        fprintf(stderr, "[mode] HI -> LO at idle instant\n");
    }
}
```

Notes on behavior (varies by platform and OS):

- On Linux, per-thread CPU-time timers (`timer_create` with `CLOCK_THREAD_CPUTIME_ID`) can signal budget exhaustion, but delivery latency and signal handling add jitter to the enforcement point. A kernel-level mechanism such as `SCHED_DEADLINE` budget enforcement or an RTOS with timing protection gives tighter control.
- Aborting a job requires **cooperative abort points** or a kernel-supported kill. Asynchronous cancellation in the middle of a critical section can corrupt shared state, so jobs should poll an abort flag at safe points.
- The mode variable must be read consistently by all cores (atomic access with suitable memory ordering) and the switch must be treated as a protected, logged event.

---

### Case Study: Mobile Manipulator with Mixed Criticality

A collaborative mobile manipulator combines safety functions certified to a high assurance level with non-certified perception and planning.

| Function | Criticality | Period | Notes |
| --- | --- | --- | --- |
| Safety-rated torque and speed monitor | HI (highest) | 1 ms | Independent plausibility check, triggers protective stop |
| Joint servo loop | HI | 1 ms | Drives the motors, certified against bounded timing |
| Human-detection safety zone monitor | HI | 10 ms | Processes the safety laser scanner input |
| State estimator | Medium | 5 ms | Used by planners, safety monitor uses its own simple estimate |
| Trajectory planner step | LO | 50 ms | Complex, unverified, may overrun |
| Perception (point cloud processing) | LO | 100 ms | GPU-assisted, highly variable |
| Telemetry and logging | LO | 1 s | Best effort |

**Architecture**

1. **Hardware partition:** the safety monitor and zone monitor run on a lockstep safety microcontroller with its own watchdog and a hardwired path to the safe-torque-off circuit. The application processor runs servo, estimation, planning, and perception.
2. **Application processor partitioning:** a static partitioning hypervisor or core isolation separates the servo core(s) from the cores running perception and planning, with cache partitioning and a memory bandwidth regulator on the perception cores.
3. **Scheduling:** servo and estimator tasks use fixed priorities with AMC-style analysis. The LO planner and perception run in reservation servers sized for their LO-mode bandwidth, so an overrun consumes only their own budget.
4. **Safety shell pattern:** the planner proposes a trajectory, a simple HI-criticality validator clamps velocity, acceleration, and workspace limits before commands reach the servo loop. The planner never needs to be certified at the servo's assurance level.
5. **Communication:** the planner and perception publish through single-writer, lock-free buffers with sequence numbers and timestamps. The servo loop treats stale or out-of-range data as invalid and holds the last safe command for a bounded time, then brakes.
6. **Mode manager:** a supervisor defines three states: *nominal* (everything running), *degraded* (perception and planner reduced to slow rate or paused, robot limited to reduced speed), and *safe stop*. Entering *degraded* is triggered by budget overruns, a missed heartbeat from the planner, or a plausibility failure. Recovery to *nominal* requires a stable quiet period and is rate limited.
7. **Monitoring:** per-task execution-time monitors, deadline-miss counters, and heartbeat watchdogs feed the mode manager and a black-box log.
8. **Verification:** WCET analysis (or conservative measurement with margin) for HI tasks, AMC schedulability with OPA, interference measurement under worst-case LO co-runner stress, fault-injection tests that force a LO overrun and a HI overrun, and an argument for freedom from interference that is reviewed alongside the hazard analysis.

Observation: in this design, the strongest guarantees come from **architecture** (separate safety processor, partitioning, safety shell) rather than from a clever scheduling algorithm. The MCS scheduling analysis then covers the HI tasks that share a processor, and its assumptions are protected by the enforcement mechanisms.

---

### Verification and Evidence

| Activity | Purpose |
| --- | --- |
| Hazard analysis and criticality assignment | Derive the criticality of each function from the severity of failure effects |
| WCET at each level | Establish $C_i(\mathrm{LO})$ and $C_i(\mathrm{HI})$ with documented methods |
| Schedulability analysis | AMC-rtb or AMC-max (fixed priority), EDF-VD or demand-based tests (EDF), including overheads and blocking |
| Interference analysis | Show that cross-criticality interference on caches, memory, buses, and interrupts is bounded and included in WCETs |
| Isolation testing | Run a deliberately faulty LO task (infinite loop, memory scribble, lock hogging, DMA flooding) and show HI tasks stay within bounds |
| Mode-change testing | Exercise every transition, including repeated switching, switches during resource holding, and switches at the worst instant identified by analysis |
| Recovery testing | Verify state consistency after LO jobs are aborted and after return to LO mode |
| On-target timing measurement | Confirm that observed latency and execution times remain under the analytic bounds |
| Configuration management | Pin the analyzed binary, kernel, hypervisor, and hardware configuration |

---

### Common Pitfalls

- Equating criticality with priority, or assuming rate-monotonic priorities protect critical tasks.
- Applying AMC or EDF-VD analysis **without enforcing budgets**, so a rogue LO task can break the assumptions.
- Using one WCET estimate for everything instead of separate $C_i(\mathrm{LO})$ and $C_i(\mathrm{HI})$ derived with defensible methods.
- Ignoring **multicore interference**: the WCETs used by the analysis may not hold when a LO workload thrashes the shared cache or memory bus.
- Treating the mode switch as instantaneous and free. Jobs in flight, locks held, and queued work all need explicit handling.
- Dropping LO tasks without checking that the **state they leave behind** is consistent for HI tasks that depend on it.
- Letting a HI task **block on a lock or wait on data** produced by a LO task.
- Unbounded **mode oscillation**, which starves LO functions or causes thrashing.
- Forgetting that HI mode must also account for **interrupt handlers, drivers, and kernel time** that belong to no task.
- Relying on analysis results from a published algorithm without checking that the task model assumptions (implicit deadlines, dual criticality, abandonment of LO tasks, independence) match the system.
- Assuming a general-purpose OS provides certification-grade isolation merely because it offers real-time scheduling classes.
- Treating a software-only argument as sufficient for the highest assurance levels when an independent hardware monitor is the expected design.

---

### Choosing an Approach

```mermaid
flowchart TD
    A["Functions of different assurance levels on one platform"] --> B{"Can the highest-criticality<br/>functions run on a separate<br/>safety processor?"}
    B -->|Yes| C["Hardware segregation<br/>narrow, monitored interface"]
    B -->|No| D{"Spatial and temporal isolation<br/>available? Hypervisor, MPU, MMU, servers"}
    D -->|No| E["Raise all code to the highest level<br/>or change platform"]
    D -->|Yes| F{"Scheduler type?"}
    F -->|Fixed priority| G["AMC-rtb or AMC-max<br/>with Audsley OPA"]
    F -->|EDF| H["EDF-VD or demand-bound test"]
    F -->|Time-triggered| I["Static table with per-criticality windows"]
    G --> J["Define degradation policy,<br/>mode-change protocol, recovery"]
    H --> J
    I --> J
    C --> J
    J --> K["Bound multicore interference,<br/>verify isolation and mode changes"]
```

---

**Conclusion**

Mixed-criticality systems reconcile two goals that pull in opposite directions: strong guarantees for safety-relevant functions, and efficient sharing of one platform with functions that are complex, variable, or uncertified. The Vestal model captures this by giving each task multiple WCET estimates and defining correctness per mode, and algorithms such as SMC, AMC, and EDF-VD turn it into analyzable schedules. Those results depend on enforcement: budget timers, reservations, partitioning, and bounded interference are what make the model's assumptions true on real hardware. In robotics and automation, the most reliable designs combine architectural segregation (a separate safety processor or hypervisor partition, a safety shell around complex planners, one-way lock-free communication) with scheduling analysis for the tasks that do share a core, explicit mode-change and recovery design, and thorough fault-injection testing of the isolation claims.

**Related Topics**

- Response Time and Schedulability Analysis, including blocking and release jitter
- Worst Case Execution Time Analysis and multicore interference
- Priority Inversion and Resource Sharing Protocols
- Constant Bandwidth Server and reservation-based scheduling
- ARINC 653 time and space partitioning
- Separation kernels, MILS, and hypervisors (seL4, Jailhouse, Xen) for embedded systems
- Cache partitioning and memory bandwidth regulation
- Functional safety standards (ISO 26262, IEC 61508, ISO 13849) and freedom from interference
- Safety monitors and the simplex or monitor-actuator architecture pattern
- Imprecise computation and graceful degradation models
- Execution time monitoring and runtime verification
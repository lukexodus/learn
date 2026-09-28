## Dispatching Priority Rules: FCFS, EDD, SPT, Slack, and Critical Ratio


### Overview

Dispatching priority rules are the decision logic used at the shop floor level to determine the sequence in which competing jobs are processed at a work center when more than one job is queued and ready to run. While CRP and finite scheduling determine *when* work should occur at an aggregate/planning level, dispatching rules operate in real time (or near-real time) on the **dispatch list** — the ranked set of jobs currently waiting at a work center — to answer the operational question: *which job goes next?*

These rules are foundational to Production Activity Control (PAC) and are embedded in both manual shop-floor practice and automated finite scheduling/APS sequencing logic.

### Position in Execution Flow

```mermaid
flowchart TD
    A[MRP Planned Orders] --> B[CRP - Capacity Validation]
    B --> C[Order Release to Shop Floor]
    C --> D[Work Center Queue - Multiple Jobs Waiting]
    D --> E[Dispatching Priority Rule Applied]
    E --> F[Dispatch List - Ranked Sequence]
    F --> G[Operator/Machine Processes Next Job]
    G --> H[Job Complete - Move to Next Operation]
    H --> D
```

### Core Concepts

- **Key Points**
  - Dispatching rules are applied **dynamically**, re-evaluated each time a work center becomes free or the queue changes
  - Different rules optimize for different objectives: due-date performance, minimizing flow time, minimizing WIP, or balancing multiple criteria
  - No single rule is universally optimal — the best rule depends on shop conditions (utilization level, due-date tightness, job mix)
  - Dispatching rules are typically generated automatically by the ERP/MES based on data already present (due dates, routings, standard times) rather than requiring separate data entry

### 1. First Come, First Served (FCFS)

FCFS sequences jobs strictly in the order they arrived at the work center queue, with no regard to due date, processing time, or downstream urgency.

**Key Points**

- Simplest rule to implement and explain; perceived as inherently "fair"
- Ignores job urgency entirely — a low-priority job that arrived first blocks a critical job that arrived second
- Tends to produce inconsistent due-date performance since arrival order is unrelated to due-date pressure
- Common in service/administrative contexts and simple shops with low product-mix complexity; rarely optimal in complex job shops

**Example**

| Job | Arrival Time | Due Date | Processing Time |
| --- | --- | --- | --- |
| J1 | Day 1 | Day 10 | 3 days |
| J2 | Day 2 | Day 4 | 1 day |
| J3 | Day 3 | Day 6 | 2 days |

FCFS sequence: J1 → J2 → J3. J2, despite being due in just 2 more days, waits behind J1 and will likely be **late** (finishes Day 4 only if J1 finishes exactly on Day 4; more realistically J2 finishes Day 4, right at its due date, with zero margin, while a more urgency-aware rule would have run it first).

### 2. Earliest Due Date (EDD)

EDD sequences jobs in ascending order of their due dates — the job due soonest goes first, regardless of arrival time or processing time.

**Key Points**

- Directly targets minimizing the **maximum lateness** across all jobs — a well-established result in scheduling theory
- Simple to compute and widely used as a default or benchmark rule
- Does not account for processing time, so a long job with a near due date can still delay several shorter jobs behind it
- Performs well when due dates are the dominant priority and there's no severe capacity constraint

**Example (same jobs as above):**

EDD sequence (by due date): J2 (Day 4) → J3 (Day 6) → J1 (Day 10)

- J2 finishes Day 2 + 1 = Day 3 (due Day 4) → **on time, 1 day early**
- J3 starts Day 3, finishes Day 3 + 2 = Day 5 (due Day 6) → **on time, 1 day early**
- J1 starts Day 5, finishes Day 5 + 3 = Day 8 (due Day 10) → **on time, 2 days early**

All three jobs finish on time under EDD, compared to FCFS where J2 was at risk.

### 3. Shortest Processing Time (SPT)

SPT sequences jobs in ascending order of their processing time at the current operation — the quickest job to run goes first.

**Key Points**

- Mathematically proven to minimize **average flow time** (average time jobs spend in the system) and minimize average WIP/queue levels across a set of jobs — a classic scheduling theory result
- Tends to produce excellent throughput and low average lateness statistics
- Major weakness: **job starvation** — long jobs can be perpetually pushed behind a continuous stream of shorter jobs, causing extreme lateness for a few jobs even while average performance looks excellent
- Often combined with a truncation rule (e.g., "any job waiting more than X days automatically jumps to top priority") to prevent starvation

**Example (same jobs):**

SPT sequence (by processing time): J2 (1 day) → J3 (2 days) → J1 (3 days)

- J2 finishes Day 2 + 1 = Day 3 (due Day 4) → on time
- J3 finishes Day 3 + 2 = Day 5 (due Day 6) → on time
- J1 finishes Day 5 + 3 = Day 8 (due Day 10) → on time

In this small example SPT coincidentally matches EDD's sequence, but in larger job sets with due dates uncorrelated to processing time, SPT and EDD diverge significantly, and SPT can strand long, urgent jobs behind a queue of short, less-urgent ones.

### 4. Slack Time (Least Slack First)

Slack Time sequences jobs by the amount of **slack** — the time remaining before the due date minus the remaining processing time required. The job with the least slack (most time pressure relative to work remaining) goes first.

**Calculation:**

$$Slack = (Due\ Date - Today) - Remaining\ Processing\ Time$$

- Negative or low slack indicates urgent, at-risk jobs
- High slack indicates jobs with comfortable buffer

**Key Points**

- Accounts for both due date urgency *and* remaining work, unlike EDD (due date only) or SPT (processing time only)
- Considered more balanced than either EDD or SPT alone in many job-shop studies
- Requires knowing total remaining processing time across all remaining operations, not just the current one — more data-intensive to compute accurately
- Slack can be recalculated dynamically as a job moves through operations, since remaining processing time decreases

**Example**

| Job | Due Date (days from today) | Remaining Processing Time (days) | Slack |
| --- | --- | --- | --- |
| J1 | 10 | 5 | 5 |
| J2 | 4 | 1 | 3 |
| J3 | 6 | 4 | 2 |

Slack sequence (ascending slack, least first): J3 (slack 2) → J2 (slack 3) → J1 (slack 5)

J3 is prioritized first despite having a later due date than J2, because J3 has more remaining work relative to its time budget — a distinction EDD alone would miss.

### 5. Critical Ratio (CR)

Critical Ratio is a dynamic, ratio-based rule that compares time remaining until due date against work remaining (lead time still required). Jobs are sequenced by ascending Critical Ratio — the lowest ratio (most behind schedule) goes first.

**Calculation:**

$$CR = \frac{Time\ Remaining\ Until\ Due\ Date}{Work\ (Lead\ Time)\ Remaining}$$

**Interpretation:**

- $CR < 1$: job is **behind schedule** (less time remains than work required) — high priority, at risk of lateness
- $CR = 1$: job is **exactly on schedule**
- $CR > 1$: job is **ahead of schedule** — has slack, lower priority
- $CR \leq 0$: job is already past due

**Example**

| Job | Time Remaining (days) | Work Remaining (days) | CR |
| --- | --- | --- | --- |
| J1 | 8 | 5 | 1.60 |
| J2 | 3 | 4 | 0.75 |
| J3 | 6 | 6 | 1.00 |

Critical Ratio sequence (ascending, most urgent first): J2 (0.75) → J3 (1.00) → J1 (1.60)

J2 is flagged as behind schedule ($CR < 1$) and prioritized first; J1 has the most comfortable buffer ($CR > 1$) and is prioritized last.

**Key Points**

- Self-normalizing: automatically adapts to changing conditions as time and work remaining both shift day to day, without needing separate slack recalculation logic
- Widely implemented in ERP dispatch list reports because both inputs (due date, remaining routing time) are readily available from existing MRP/routing data
- A job's CR can be recalculated at every operation, allowing continuous re-prioritization as the job moves through the shop
- Like Slack, CR balances due-date urgency with remaining work, but expresses the relationship as a ratio rather than a difference, which some practitioners find more intuitive for relative comparison across jobs of different time scales

### Comparative Summary

| Rule | Inputs Used | Optimizes For | Key Weakness |
| --- | --- | --- | --- |
| FCFS | Arrival time only | Simplicity, perceived fairness | Ignores urgency entirely |
| EDD | Due date only | Minimizing maximum lateness | Ignores processing time; long jobs can delay others |
| SPT | Processing time only | Minimizing average flow time/WIP | Can starve long jobs indefinitely |
| Slack | Due date + remaining work (difference) | Balances urgency and workload | More data-intensive; can be volatile as recalculated |
| Critical Ratio | Due date + remaining work (ratio) | Balances urgency and workload, self-normalizing | Same data requirements as Slack; ratio can be less intuitive at extreme values |

### Choosing a Dispatching Rule

```mermaid
flowchart TD
    A[Shop Floor Priority Objective] --> B{Primary Goal?}
    B -->|Simplicity / low data requirements| C[FCFS]
    B -->|Minimize late jobs / max lateness| D[EDD]
    B -->|Minimize average flow time / WIP| E[SPT with starvation safeguard]
    B -->|Balance due date and workload| F{Preference?}
    F -->|Absolute difference| G[Slack Time]
    F -->|Relative ratio, self-normalizing| H[Critical Ratio]
```

[Inference] The relative real-world performance of these rules (e.g., how much SPT reduces average flow time vs. EDD) depends heavily on shop-specific conditions — utilization level, job mix variability, and due-date tightness — and is typically established through discrete-event simulation of the specific shop rather than assumed from general scheduling theory alone.

### Implementation in ERP/MES Systems

Dispatching rules are commonly surfaced as a **dispatch list report** or **sequencing recommendation** within the production execution module:

- ERP/MES systems typically calculate Critical Ratio or a similar composite priority score automatically from order due dates and routing remaining-time data already present in the system
- Dispatch lists are often refreshed daily or in real time as MES captures job completions and queue changes
- Many systems allow multiple rules to be available simultaneously, letting supervisors select or override the rule per work center or situation (e.g., defaulting to Critical Ratio but allowing manual override for a hot customer order)

[Inference] The specific rule(s) natively supported, and whether composite or custom rules can be configured, vary by ERP/MES vendor and version; current system documentation should be consulted for exact capability.

### Common Pitfalls

- Applying SPT shop-wide without a starvation safeguard, allowing long, high-value jobs to be perpetually deprioritized
- Using FCFS by default without recognizing it optimizes for nothing in particular — it should be a deliberate choice (e.g., regulatory/fairness requirement), not a default from inaction
- Treating a dispatching rule as a substitute for capacity planning — sequencing cannot fix a work center that is structurally overloaded; it can only optimize the order in which existing overload is processed
- Failing to recalculate Slack or Critical Ratio dynamically as jobs move through operations, leaving dispatch priority based on stale data
- Switching dispatching rules frequently without simulation or data to support the change, introducing instability into shop floor sequencing behavior

**Next Steps**

- Production Activity Control (PAC) and shop floor execution systems
- Finite scheduling and Advanced Planning and Scheduling (APS)
- Input/Output Control and queue management
- Theory of Constraints (TOC) and drum-buffer-rope scheduling
- Manufacturing Execution Systems (MES) and real-time dispatch list generation
- Discrete-event simulation for scheduling rule evaluation
## Combining Kanban with Scrum (Scrumban)


### Overview

Scrumban is a hybrid method that layers Kanban's continuous-flow visualization and WIP limits onto Scrum's structural cadences (planning, review, retrospective) and team roles. It emerged as a pragmatic response to two common failure modes: pure Scrum's rigidity when work arrives unpredictably (e.g., urgent hardware failures during a fixed sprint), and pure Kanban's lack of planning ceremony that can leave stakeholders without predictable checkpoints.

**Key Points**

- Retains from Scrum: fixed-length planning/review cadence, retrospectives, backlog refinement, defined roles (optional, often loosened)
- Retains from Kanban: continuous pull-based flow, explicit WIP limits per column, cumulative flow diagrams, no fixed-length iteration boundary for individual items
- Discards: sprint commitment (a fixed batch of work promised for a fixed timebox) and story-point velocity as the primary planning unit
- Discards: mandatory daily standups in the classic Scrum sense (often replaced with an as-needed or triggered "replenishment" meeting)

### Why Robotics Teams Adopt Scrumban

Pure Scrum assumes work items are estimable and interruption is exceptional. Robotics development routinely violates both assumptions:

- **Fabrication and testing durations are highly variable** — a 3D print or PCB fabrication run may take 6 hours or 6 days depending on queue and failure rate, making story-point estimation for hardware tasks unreliable compared to pure software tasks.
- **Hardware failures are urgent and unscheduled** — a motor driver burning out during integration testing cannot wait for the next sprint boundary; it needs to enter the flow immediately.
- **Cross-discipline dependencies create natural queues** — firmware work is frequently blocked on mechanical completion and vice versa, which Kanban's WIP limits and blocked-state tracking surface more directly than Scrum's sprint burndown does.

Scrumban addresses this by removing the sprint *commitment* while retaining sprint *cadence*: the team still meets on a regular cycle to plan and reflect, but work flows continuously through Kanban-style pull rather than being locked into a fixed sprint batch.

### Core Mechanics

```mermaid
flowchart LR
    subgraph Backlog
        A[Prioritized Backlog]
    end
    subgraph "Kanban Board (WIP-limited)"
        B[Ready] --> C[In Progress]
        C --> D[Review]
        D --> E[Done]
    end
    A -->|Pull on trigger| B
    E -->|Feeds| F[Cadence-based Review/Retro]
    F -->|Informs| A
```

#### 1. Pull-Based Replenishment (replaces Sprint Planning as a commitment ceremony)

Instead of committing to a fixed sprint backlog, the team pulls new items into the "Ready" column only when capacity opens up, governed by an explicit WIP limit. This is the **planning trigger**, not a calendar trigger.

**Example**

If the "In Progress" column has a WIP limit of 5 and currently holds 5 items, no new item is pulled regardless of how much sprint time remains. When an item completes and count drops to 4, the team pulls exactly one replacement — not a batch — from the top of the prioritized backlog.

#### 2. On-Demand Planning ("Planning Trigger")

A common Scrumban implementation rule: trigger a planning/replenishment meeting when the Ready buffer drops below a threshold (e.g., 2 items remaining), rather than on a fixed weekly schedule. This decouples planning frequency from an arbitrary calendar boundary and ties it directly to actual consumption rate.

$$\text{Trigger} \iff |\text{Ready}| \leq threshold$$

#### 3. Retained Cadences

Most Scrumban implementations retain fixed-interval ceremonies even though work itself flows continuously:

| Ceremony | Retained? | Adaptation |
| --- | --- | --- |
| Sprint Planning | Replaced | On-demand replenishment, triggered by buffer depletion |
| Daily Standup | Optional | Often replaced by a "flow meeting" focused on blocked items and aging WIP, not per-person status |
| Sprint Review | Retained | Fixed cadence (e.g., biweekly) for stakeholder demo, independent of item completion timing |
| Retrospective | Retained | Fixed cadence, focused on flow metrics (cycle time, throughput) rather than velocity |
| Sprint Commitment | Discarded | No fixed batch promised; WIP limits govern flow instead |

#### 4. Bucket-Size Planning

A specific Scrumban planning technique using three horizon "buckets" instead of a single backlog:

- **Bucket 1 (1-3 months)**: committed, refined items ready to enter the Ready column
- **Bucket 2 (3-6 months)**: rough initiatives, not yet broken into pull-ready items
- **Bucket 3 (6-12+ months)**: strategic themes, unrefined

Items move from Bucket 3 → 2 → 1 as they approach execution, refined progressively rather than all at once — useful for a robotics roadmap where a 12-month "autonomous navigation" theme only needs sub-task-level detail once mechanical and sensor prerequisites are closer to ready.

### WIP Limits in a Scrumban Context

Unlike pure Kanban, where WIP limits are typically per-column only, Scrumban commonly layers a **cadence-scoped WIP ceiling** on top: a maximum count of items the team will have in progress *during the current review interval*, independent of column-level limits, to prevent the review cadence from becoming meaningless (i.e., reviewing dozens of unrelated in-flight items).

**Example**

A team with a biweekly review cadence and 4 engineers might set a per-column WIP limit of 2 on "Firmware Integration" (physical bottleneck: one test rig) *and* an overall cadence WIP ceiling of 8 items in progress across the whole board, ensuring the review meeting stays focused.

### Metrics Used

Scrumban discards Scrum's velocity (story points per sprint) as the primary forecasting metric and substitutes Kanban flow metrics, since work is no longer batched into fixed-length commitments:

- Cycle time and lead time distributions (percentile-based, not averaged)
- Throughput (items/week), used for Monte Carlo–style forecasting rather than velocity-based sprint capacity planning
- Cumulative flow diagrams to monitor bottlenecks across the mixed hardware/software pipeline

This directly reuses the formal relationship given by Little's Law — $Lead\ Time = WIP / Throughput$ — as the mathematical justification for the team's WIP limits, rather than relying on sprint-boundary estimation accuracy.

### Comparison Table: Scrum vs. Kanban vs. Scrumban

| Dimension | Scrum | Kanban | Scrumban |
| --- | --- | --- | --- |
| Work batching | Fixed sprint commitment | Continuous flow | Continuous flow |
| Planning cadence | Fixed (every sprint) | None mandated | Fixed cadence, but replenishment is trigger-based |
| WIP control | Implicit (sprint scope) | Explicit per-column limits | Explicit per-column + cadence ceiling |
| Primary metric | Velocity (story points/sprint) | Cycle time, throughput | Cycle time, throughput |
| Roles | Defined (PO, SM, Dev Team) | Not prescribed | Often loosened/optional |
| Estimation | Story points, planning poker | Often none (count-based) | Often none, or lightweight sizing |
| Best fit | Stable, predictable scope | Highly variable, interrupt-driven work | Mixed: interrupt-driven work + stakeholder cadence needs |

### Common Failure Modes When Adopting Scrumban

**Key Points**

- **Cargo-culting both systems' overhead**: retaining Scrum's full ceremony set *and* adding Kanban's board discipline without removing anything increases process burden rather than reducing it — the discarded elements (sprint commitment, velocity-based planning) must actually be dropped, not just supplemented.
- **WIP limits set without data**: initial WIP limits should be informed by current team capacity (e.g., roughly the number of concurrent items historically completed without excessive multitasking), not chosen arbitrarily; ill-fitted limits either starve the board or fail to constrain overload.
- **Treating the cadence review as a status meeting**: since work isn't batched to the cadence, the review should focus on flow health (aging WIP, bottleneck bands on the CFD) rather than "what did you do this sprint," which reintroduces sprint-thinking onto non-sprint-bound work.
- **No explicit blocked-state tracking**: without a distinct "Blocked" sub-state (common for hardware items waiting on parts or lab equipment), blocked time gets silently absorbed into active-state cycle time, distorting flow efficiency calculations.

### When to Choose Scrumban Over Pure Kanban or Pure Scrum

**Key Points**

- Choose **pure Scrum** when scope is well-understood, estimable, and stable sprint-to-sprint (e.g., a mature software product with low interrupt rate).
- Choose **pure Kanban** when there is no stakeholder need for fixed-cadence ceremony and work is purely service-oriented (e.g., a support/maintenance queue).
- Choose **Scrumban** when both conditions hold simultaneously: work arrival is unpredictable or interrupt-heavy (typical of hardware-software co-development) *and* stakeholders or funding structures require a predictable review/demo cadence — the common case for a robotics team reporting to a competition timeline or sponsor milestones while managing unpredictable fabrication and integration delays day-to-day.

**Next Steps**

- WIP limit calibration from historical throughput data
- Bucket-size planning for multi-horizon robotics roadmaps
- Blocked-state tracking and flow efficiency measurement
- Monte Carlo forecasting using throughput distributions
- Class-of-service policies for mixed hardware/software backlogs
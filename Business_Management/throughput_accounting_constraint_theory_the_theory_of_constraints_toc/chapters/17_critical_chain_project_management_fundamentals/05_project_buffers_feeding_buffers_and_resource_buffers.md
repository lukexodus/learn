## Project Buffers, Feeding Buffers, and Resource Buffers

### Overview

Critical Chain Project Management (CCPM) uses three structurally distinct buffer types — the Project Buffer, the Feeding Buffer, and the Resource Buffer — each protecting a different element of the schedule against a different source of variability. Together they replace the diffuse, individually-held safety margin of traditional task-level estimating with explicit, purpose-built protection placed exactly where the schedule's vulnerabilities actually occur: at the project's committed finish date, at points where non-critical work merges into the critical chain, and at points where a constrained resource must be available precisely on cue.


### Project Buffer

**Key Points**

- The **Project Buffer** is placed at the very end of the critical chain, between the last critical chain task and the project's committed due date, protecting the overall project completion date against the accumulated variability of every task on the critical chain itself.
- It is sized by aggregating the safety margin removed when critical chain tasks were cut from their padded (high-confidence) estimates down to aggressive (roughly 50th-percentile) estimates, using a defined buffer-sizing method such as Cut-and-Paste or Root-Square-Error.
- The Project Buffer is the primary object of ongoing project health monitoring: **buffer consumption** (how much of the Project Buffer has been used) is tracked against **critical chain percentage complete**, producing the Red/Yellow/Green status commonly used to trigger management attention.
- Unlike task-level padding, the Project Buffer is deliberately visible and explicitly communicated as *the* schedule's safety margin — its consumption is the metric project managers act on, rather than individual task lateness.

**Example**

If a critical chain's aggressive-estimate total is 22 days and buffer sizing (via Cut-and-Paste, roughly 50% of the 13 days of safety removed from the original padded estimates) yields a Project Buffer of approximately 6–7 days, the committed project due date becomes roughly 28–29 days — shorter than the original fully-padded 35-day estimate, while still carrying explicit, trackable protection.

### Feeding Buffer

**Key Points**

- A **Feeding Buffer** is placed at each point where a non-critical-chain path ("feeding path" or "feeding leg") merges into the critical chain, protecting the critical chain from being delayed by variability on the feeding path.
- Without a Feeding Buffer, any overrun on a feeding path would directly push back the start of the critical chain task it merges into — effectively making that feeding path critical at the moment of overrun, even though it was not originally identified as part of the critical chain.
- Feeding Buffers are sized the same way as the Project Buffer (via Cut-and-Paste or Root-Square-Error), but calculated from the safety removed along that specific feeding path rather than from the main chain.
- A project can have multiple Feeding Buffers — one at each merge point — and the number of Feeding Buffers scales with the network's structural complexity (how many non-critical paths eventually rejoin the critical chain).

**Example**

If Task X and Task Y form a feeding path (X→Y) that merges into critical chain Task B, and the aggressive estimates for X and Y total 5 days with 3 days of pooled safety removed from their original padded estimates, a Feeding Buffer of roughly 1.5–2 days (depending on the sizing method) is inserted between Task Y's completion and Task B's start — ensuring minor overruns on the X→Y path do not immediately delay the critical chain.

### Resource Buffer

**Key Points**

- The **Resource Buffer** differs structurally from the other two: it is not a block of elapsed time inserted into the schedule, but an **advance notification mechanism** ensuring a specific constrained resource is alerted and prepared to begin work on a critical chain task at the moment it is needed.
- Resource Buffers address a distinct risk from Project and Feeding Buffers: even if the schedule's timing is perfectly accurate, a critical chain task can still be delayed if the assigned resource is unavailable (committed elsewhere, unaware of the impending handoff, or not staffed/equipped) at the moment its predecessor task completes.
- In practice, a Resource Buffer is typically implemented as a scheduled alert or checkpoint issued to the resource (and their manager, in multi-project environments) some defined interval before the resource's critical chain task is due to start — giving them time to wrap up other commitments and be genuinely ready.
- Because Resource Buffers do not add elapsed duration to the schedule, they do not appear in Gantt-style time calculations the way Project and Feeding Buffers do; their function is behavioral and coordinative rather than statistical.

### Buffer Placement Diagram

```mermaid
flowchart LR
    subgraph CriticalChain[Critical Chain]
    CC1[Task A] --> CC2[Task B] --> CC3[Task C] --> PB[Project Buffer] --> Due((Committed
Due Date))
    end

    subgraph Feeding[Feeding Path]
    FX[Task X] --> FY[Task Y] --> FB[Feeding Buffer]
    end

    FB --> CC2

    RB[Resource Buffer
advance alert] -.notifies resource
before task start.-> CC3
```

### Comparative Summary

| Buffer Type | Protects | What it guards against | Form in the schedule | Sizing basis |
| --- | --- | --- | --- | --- |
| **Project Buffer** | The project's committed due date | Accumulated variability across all critical chain tasks | Block of elapsed time at chain end | Safety removed from critical chain task estimates |
| **Feeding Buffer** | The critical chain's start times | Delays on non-critical feeding paths propagating into the critical chain | Block of elapsed time at each merge point | Safety removed from that specific feeding path's task estimates |
| **Resource Buffer** | Timely resource availability | A constrained resource being unavailable exactly when the critical chain needs it | Advance notification/alert, not elapsed time | Lead time needed for resource to disengage from other work |

### Buffer Status Monitoring Across Types

**Key Points**

- Project Buffer and Feeding Buffer consumption are both typically tracked using the same Red/Yellow/Green zone methodology: percentage of buffer consumed plotted against percentage of the relevant chain completed, with consumption disproportionate to progress triggering escalating management attention.
- A Feeding Buffer running into its Red zone is a localized signal — it indicates the specific feeding path is at risk of impacting the critical chain at its merge point, allowing corrective action (expediting the feeding path, reallocating resources to it) before the critical chain itself is actually affected.
- Resource Buffer "consumption" is not typically measured in the same percentage-based way; its effectiveness is instead evaluated by whether the resource was, in practice, available and ready at the point of handoff — a binary or near-binary outcome per instance rather than a continuously tracked quantity.
- [Inference] In multi-project CCPM environments, Resource Buffers are generally considered to carry outsized importance relative to their structural simplicity, since resource contention across multiple concurrent projects is frequently identified as a larger practical source of critical chain disruption than pure task-duration variability, which Project and Feeding Buffers are primarily designed to absorb.

### Common Implementation Pitfalls

- **Treating the Resource Buffer as a time buffer.** Inserting elapsed schedule time under the label "Resource Buffer" (rather than an advance-notice mechanism) conflates it with Feeding Buffer logic and misrepresents what the buffer is actually protecting against.
- **Omitting Feeding Buffers at minor merge points.** Small feeding paths are sometimes judged "not worth" a Feeding Buffer, but any unprotected merge point reintroduces a direct-delay vulnerability to the critical chain regardless of the feeding path's apparent size.
- **Sizing all buffers with a single organization-wide rule of thumb.** Applying a flat percentage (e.g., "buffer is always 50% of chain duration") without following Cut-and-Paste or Root-Square-Error calculations specific to each chain's actual removed safety tends to produce buffers that are poorly calibrated to the real variability of the tasks they protect.
- **Monitoring only the Project Buffer.** Focusing exclusively on Project Buffer status while ignoring Feeding Buffer status can allow a feeding-path problem to go unaddressed until it has already consumed enough slack to threaten the merge point, by which time corrective options are more limited.

**Conclusion**

Project Buffers, Feeding Buffers, and Resource Buffers together form CCPM's complete protective architecture: the Project Buffer absorbs the aggregated variability of the critical chain itself, Feeding Buffers isolate the critical chain from disruption originating on subordinate paths, and Resource Buffers address the distinct, non-time-based risk of resource unavailability at the moment of handoff. Each buffer type targets a specific, structurally different failure mode, which is why CCPM treats them as three separate mechanisms rather than a single undifferentiated safety allowance.

**Related Topics**

- Removing Task-Level Safety and Aggregating into Buffers
- Buffer Sizing Methods: Cut-and-Paste versus Root-Square-Error
- Buffer Management and Buffer Status Zones (Red/Yellow/Green)
- Resource Contention and Multitasking Problems
- Critical Path Method versus Critical Chain
- Staggered Multi-Project Release and the Drum Resource Concept
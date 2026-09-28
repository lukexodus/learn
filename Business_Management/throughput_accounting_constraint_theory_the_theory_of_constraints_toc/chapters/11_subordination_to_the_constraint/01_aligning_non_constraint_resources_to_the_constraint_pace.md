## Aligning Non-Constraint Resources to the Constraint Pace

### Core Principle of Subordination

Subordination is the third of the Five Focusing Steps, applied after the constraint has been identified and exploited. It requires that every non-constraint resource in the system deliberately adjusts its own operating pace, scheduling priority, and local performance targets to match the rate at which the constraint can process work — rather than each resource independently maximizing its own output or efficiency. This is frequently the most organizationally difficult step of the five, because it requires non-constraint resources to deliberately produce *less* than their maximum possible output, directly contradicting local efficiency metrics that most operations are traditionally measured against.

### Why Non-Constraint Resources Must Slow to the Constraint's Rate

System Throughput is bounded by the constraint's capacity, regardless of how fast any non-constraint resource can run. A non-constraint resource producing faster than the constraint consumes its output does not increase system Throughput — every unit produced beyond what the constraint can absorb becomes excess work-in-process (WIP) inventory sitting in queue, generating no additional revenue while consuming material, storage, and handling cost.

$$\text{System Throughput Rate} = \min(\text{Rate}_{R_1}, \text{Rate}_{R_2}, \ldots, \text{Rate}_{R_n}) = \text{Rate}_{constraint}$$

This is a direct restatement of the identification logic established through capacity-versus-demand analysis: the constraint's available capacity sets a ceiling that no amount of non-constraint overproduction can raise.

### The Pacing Mechanism: Drum, Buffer, and Rope Applied to Subordination

Subordination is operationally implemented through the same Drum-Buffer-Rope mechanism used for scheduling generally:

- **The Drum** (the constraint's schedule, or the due-date sequence under Simplified DBR) sets the master pace for the entire system
- **The Rope** limits material release at the front of the system to match the Drum's pace, preventing upstream resources from accumulating excess WIP ahead of the constraint even if they are individually capable of running faster
- **Buffers** (constraint buffer, or the order/throughput buffer under S-DBR) provide the timing cushion that allows non-constraint resources some local scheduling flexibility without threatening the Drum's pace, while still keeping overall release volume tied to constraint consumption rather than to each resource's individual capacity

Subordination is what makes the Rope meaningful: without non-constraint resources actually adjusting their behavior to the release-limited material flow, the Rope mechanism alone cannot prevent local overproduction from occurring anyway (e.g., resources building ahead using previously released material, or processing orders out of Drum sequence because doing so is locally more efficient).

### Worked Example

A system's identified constraint (Heat Treat, 115.92 hrs/week available capacity per the earlier capacity-versus-demand analysis) processes at a rate implying roughly 165 units/week across the current product mix. An upstream Cutting resource has 140 hrs/week of capacity and could physically process up to roughly 230 units/week of the same mix if run at its own maximum rate.

If Cutting runs at its own maximum rate rather than subordinating to Heat Treat's pace:

$$\text{Excess WIP accumulation} = 230 - 165 = 65 \text{ units/week}$$

This excess does not increase shipped output — Heat Treat still processes only 165 units/week — but it does increase WIP inventory ahead of Heat Treat by 65 units every week, extending lead time for those units, consuming floor space and working capital, and increasing the risk of engineering changes or spec obsolescence affecting inventory that has not yet reached the constraint. Subordinating Cutting means deliberately running it at a pace matched to Heat Treat's consumption rate (roughly 165 units/week equivalent, paced according to the Rope's release schedule) despite Cutting having unused theoretical capacity.

### What Subordination Requires From Non-Constraint Resource Management

**Accepting planned idle time as correct, not wasteful.** A non-constraint resource sitting idle after completing its subordinated pace of work is functioning exactly as intended — this directly contradicts traditional efficiency metrics (machine utilization %, labor efficiency %) that treat any idle time as a loss to be eliminated, and reconciling this contradiction typically requires an explicit change to how non-constraint resources are measured and evaluated (see performance-metric realignment below).

**Sequencing to match Drum priority, not local convenience.** Non-constraint resources must process work in the sequence the Drum schedule (or buffer-zone priority under S-DBR) requires, even when a different sequence would reduce that resource's own setup time or improve its own local efficiency score. A non-constraint resource resequencing jobs to minimize its own changeovers, without regard to which order the constraint needs next, can cause the correct order to arrive late at the constraint — directly undermining constraint protection despite the non-constraint resource's own metrics improving.

**Protecting constraint-bound orders above all others.** Where a non-constraint resource must choose between two competing jobs, the job destined for or immediately feeding the constraint takes priority over a job that only affects other non-constraint resources, since a delay affecting only non-constraint-to-non-constraint flow has slack to absorb, while a delay affecting constraint-bound flow directly threatens the constraint buffer.

### Diagram: Subordination Decision Logic at a Non-Constraint Resource

```mermaid
flowchart TD
    A[Non-constraint resource has<br/>multiple jobs available to run] --> B{Does any job directly feed<br/>the constraint or is in its buffer?}
    B -->|Yes| C[Prioritize constraint-bound job<br/>regardless of local setup cost]
    B -->|No| D[Sequence remaining jobs<br/>by Drum schedule / buffer priority]
    C --> E[Complete job at pace matched<br/>to constraint consumption rate]
    D --> E
    E --> F{Resource capacity remains<br/>after subordinated pace met?}
    F -->|Yes| G[Allow planned idle time<br/>do not overproduce ahead of constraint]
    F -->|No| H[Resource is at or near its<br/>own capacity - monitor for<br/>emerging secondary constraint]
```

### Realigning Local Performance Metrics

Subordination cannot succeed if non-constraint resources continue to be evaluated on local efficiency or utilization percentages, since those metrics directly reward the overproduction behavior subordination requires eliminating. Metric realignment typically involves:

- **Shifting non-constraint resource evaluation toward due-date adherence and constraint-protection reliability** (did this resource deliver the right job, in the right sequence, on time to protect the constraint buffer) rather than toward maximum output or minimum idle time
- **Explicitly communicating that planned idle time at non-constraint resources is an expected, correct outcome**, not a performance failure, to prevent local supervisors from being implicitly incentivized to override subordination in favor of visible "busyness"
- **Tracking system Throughput and buffer-zone distribution as the primary shared metrics** across all resources, rather than resource-by-resource local efficiency, so that subordinated behavior is recognized as contributing to the metric that actually matters

[Inference] This metric realignment is frequently the harder half of implementing subordination compared to the scheduling mechanics themselves, since it requires changing incentive structures and management habits that may be deeply embedded in an organization's existing reporting and evaluation culture, whereas the Drum-Buffer-Rope scheduling logic itself is a comparatively mechanical calculation once the constraint is identified.

### Subordination Across Multiple Non-Constraint Resources With Different Cushions

Not every non-constraint resource has identical capacity cushion relative to the constraint. A resource with only a small cushion (a near-critical or CCR-status resource per load-versus-capacity charting) requires more careful subordination discipline than one with substantial excess capacity, since a near-critical resource has less room to absorb its own local disruptions without itself threatening the constraint's supply. Subordination planning should therefore weight monitoring and buffer protection more heavily toward near-critical non-constraint resources, treating them as higher-risk links in the chain even though they are not themselves the system constraint.

### Relationship to Exploit and Elevate

Subordination follows directly from Exploit (maximizing the constraint's output using existing capacity) and precedes Elevate (adding capacity at the constraint when Exploit and Subordination are insufficient to meet demand). A system that exploits the constraint well but fails to subordinate non-constraint resources to its pace will still see excess WIP, extended lead times, and possible constraint disruption from out-of-sequence work arrival — undermining the very Throughput gains Exploit-step actions (setup reduction, idle-time elimination, offloading, pre-constraint QC) were designed to capture. Subordination is therefore not an optional refinement but a structural precondition for the Exploit step's gains to actually manifest as improved system-level Throughput and due-date performance.

### Related Topics

- Capacity versus demand analysis techniques
- Differences Between Classic and Simplified Drum Buffer Rope
- Order Based Release and the Full Kit Concept
- Load versus capacity charts and utilization data
- The Five Focusing Steps: Exploit versus Elevate boundary
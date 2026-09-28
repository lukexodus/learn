## Constraint Buffers, Shipping Buffers, and Assembly Buffers


### Overview

The Buffer in Drum-Buffer-Rope (DBR) scheduling is a deliberate cushion of time (occasionally expressed as inventory, but conceptually a *time* allowance) placed at strategic points in the routing to protect the system's Throughput from the inevitable statistical fluctuations of dependent processes — machine downtime, absenteeism, material delays, quality rework. Rather than trying to eliminate all variability (usually impossible and expensive) or letting variability propagate unchecked into the constraint's schedule, DBR places buffers at the specific points whose protection matters most to system performance. Three buffer types serve distinct purposes: the **Constraint Buffer**, the **Shipping Buffer**, and the **Assembly Buffer**.

---

### The Underlying Principle: Buffering Against Dependent-Event Variation

In a routing of dependent, sequential processes, statistical fluctuation at any upstream step can delay work reaching a downstream step, and — critically — these delays accumulate and cannot be offset by an equal and opposite "speeding up" later, because a resource that finishes early simply sits idle rather than transmitting the gain forward (this is the core lesson of Goldratt's dice-and-matchstick demonstration of dependent events combined with statistical fluctuation). Buffers absorb this accumulated variability at specific protection points so that the protected point — the constraint, the shipping date, or an assembly convergence — is not itself disrupted by upstream noise.

```mermaid
flowchart LR
    A[Upstream variability accumulates] --> B[Buffer absorbs the variability]
    B --> C[Protected point stays on schedule]
```

---

### Constraint Buffer

**Purpose**: Protects the constraint (Drum) resource from starvation caused by upstream variability, ensuring the system's single most valuable resource is never left idle for lack of work.

**Placement**: Immediately before the constraint resource in the routing.

**Sizing logic**: Expressed in time, not units — typically a number of days or shifts of constraint consumption, sized to absorb the expected magnitude and frequency of upstream disruption. Common practice starts with a rule-of-thumb estimate (e.g., a fraction of total upstream processing lead time) and refines it using ongoing Buffer Management data rather than a single static formula [Inference: exact sizing conventions vary by practitioner and industry; no single universal formula is treated as canonical in TOC literature].

**Consequence of undersizing**: The constraint starves — sits idle waiting for material — directly destroying Throughput, since idle constraint time can never be recovered (a lost hour at the constraint is a permanently lost hour of system capacity).

**Consequence of oversizing**: Excess WIP accumulates ahead of the constraint, inflating Investment ($I$) and lead time without a corresponding Throughput benefit, and masking real upstream reliability problems that the buffer is supposed to surface, not hide.

---

### Shipping Buffer

**Purpose**: Protects the customer due date from disruption occurring *after* the constraint — in post-constraint processing, assembly, quality inspection, packing, or logistics — ensuring on-time delivery even if minor delays occur downstream of the Drum.

**Placement**: Between the constraint's output and the final shipment/customer delivery point, sized as a time cushion ahead of the promised ship date.

**Sizing logic**: Reflects the cumulative processing time and expected variability of all operations downstream of the constraint, plus any logistics/transit uncertainty. Since work has already passed the system's tightest resource by this point, the Shipping Buffer is generally sized to the reliability of downstream steps rather than to the constraint's own capacity.

**Consequence of undersizing**: Orders miss due dates despite the constraint itself running exactly on schedule, since post-constraint variability was not adequately absorbed.

**Consequence of oversizing**: Finished or near-finished goods sit longer than necessary before shipment, again inflating $I$ without benefit, and can mask downstream process reliability issues in the same way an oversized Constraint Buffer masks upstream ones.

---

### Assembly Buffer

**Purpose**: Protects an assembly point where a constraint-processed part must converge with one or more parts produced on non-constraint routings. Because the constraint-processed part represents scarce, already-invested Throughput-generating capacity, the Assembly Buffer ensures the non-constraint parts arrive on time so the constraint's output is never left waiting — or worse, so a delay in a cheap non-constraint part idles or delays shipment of an expensive constraint-processed part.

**Placement**: At the convergence point in the routing where constraint-path output and non-constraint-path output are joined (e.g., a sub-assembly line where a machined component from the constraint is fitted with fasteners or housings produced elsewhere in the plant).

**Sizing logic**: Sized to the expected variability of the non-constraint feeder path(s), analogous in method to Constraint Buffer sizing but applied to protect the assembly point rather than the constraint resource itself.

**Why it matters disproportionately**: A part produced by the constraint embodies Throughput-critical capacity that cannot be recovered if lost — every minute the constraint spent on that part is gone regardless of what happens next. If the matching non-constraint part is late and the constraint-processed part sits waiting at assembly, the *system* has effectively wasted constraint time even though the constraint itself never stopped running — making the Assembly Buffer a direct extension of constraint protection logic, applied downstream of the Drum rather than upstream of it.

```mermaid
flowchart TD
    D((Drum: Constraint Resource)) --> CP[Constraint-processed part]
    NC1[Non-Constraint Feeder Path 1] --> AB[Assembly Buffer]
    CP --> AB
    AB --> ASM[Assembly Point]
    ASM --> SB[Shipping Buffer]
    SB --> SHIP[Customer Shipment]
```

---

### Comparative Summary

| Buffer Type | Protects | Located | Absorbs Variability From |
| --- | --- | --- | --- |
| Constraint Buffer | The Drum resource itself | Immediately before the constraint | Upstream (pre-constraint) processes |
| Shipping Buffer | The customer due date | Between constraint output and shipment | Downstream (post-constraint) processes and logistics |
| Assembly Buffer | The convergence of constraint and non-constraint parts | At the assembly point joining feeder paths | Non-constraint feeder path(s) delivering to assembly |

---

### Buffer Management: The Shared Monitoring Discipline

All three buffer types are monitored using the same Buffer Management technique — dividing the buffer's time window into three zones and tracking how much of the buffer has been "consumed" by the time material actually arrives at the protected point:

```mermaid
flowchart TD
    A["Green Zone (0-33% consumed)"] --> B[Normal - no action]
    C["Yellow Zone (34-66% consumed)"] --> D[Monitor - plan possible intervention]
    E["Red Zone (67-100%+ consumed)"] --> F[Expedite - protected point at risk]
```

A pattern of frequent red-zone arrivals at any buffer signals either (a) the buffer is undersized for the actual variability present, or (b) the feeder process(es) protected by that buffer have a genuine reliability problem needing root-cause correction — Buffer Management data is a diagnostic input for continuous improvement, not merely an expediting trigger.

---

### Interaction Across Buffer Types in a Single Routing

In a complete DBR-scheduled routing with a sub-assembly step, all three buffers can be present simultaneously, each protecting a different point:

**Worked example**: An equipment manufacturer machines a critical housing on its constraint (a five-axis machining center), which then converges at assembly with a wiring harness sourced from a non-constraint fabrication cell. Finished units then undergo final testing and packing before shipment.

- **Constraint Buffer** (sized 2 days) sits ahead of the machining center, ensuring raw housing stock always arrives before the machine needs it.
- **Assembly Buffer** (sized 1 day) sits ahead of the assembly station, ensuring the wiring harness — produced on a non-constraint cell with more variable lead time due to shared tooling — is always ready when the machined housing arrives, so the housing (embodying scarce constraint time) never waits idle.
- **Shipping Buffer** (sized 1.5 days) sits between assembly/test completion and the promised ship date, absorbing variability in final test and packing.

If Buffer Management data shows the Assembly Buffer is frequently in the red zone because the wiring harness cell has unreliable changeover times, the appropriate corrective action is process improvement at the harness cell (or an increased Assembly Buffer size as an interim measure) — not any adjustment to the Constraint Buffer or the machining center's schedule, since the disruption source and protected point are both downstream of the Drum.

---

### Common Misapplications

- **Using a single undifferentiated buffer for the whole routing**: Treating Constraint, Assembly, and Shipping protection as one generic "safety stock" figure obscures which specific variability source is driving disruption, making root-cause correction far harder.
- **Sizing the Shipping Buffer using constraint-related data**: Downstream reliability and upstream (pre-constraint) reliability are generally independent phenomena; using Constraint Buffer consumption patterns to size the Shipping Buffer conflates two different variability sources.
- **Neglecting the Assembly Buffer where only single-path routings are assumed**: In routings with any sub-assembly convergence, omitting the Assembly Buffer and simply extending the Shipping Buffer to compensate obscures which feeder path is actually responsible for delay, again weakening the diagnostic value of Buffer Management.

**Related Topics**

- Buffer Management zones and their use as a continuous-improvement feedback loop
- The Rope mechanism and its dependency on Constraint Buffer sizing
- Drum scheduling and the pacing logic each buffer type is designed to protect
- Statistical fluctuation and dependent-event variation (the dice-game demonstration)
- Multi-constraint routings and buffer placement complexity
- Demand-Driven MRP (DDMRP) buffer profiles as an extension of TOC buffer concepts
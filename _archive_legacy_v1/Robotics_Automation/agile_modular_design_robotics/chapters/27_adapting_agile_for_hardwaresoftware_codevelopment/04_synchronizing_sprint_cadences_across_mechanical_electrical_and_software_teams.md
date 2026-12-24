## Synchronizing Sprint Cadences Across Mechanical, Electrical, and Software Teams

### Overview

Where decoupling software iteration speed from hardware iteration speed addressed architecturally insulating software development from hardware's slower cadence, teams still need a concrete synchronization structure for the moments where cross-discipline coordination genuinely is required — planning, integration checkpoints, and review. This item details specific cadence-alignment patterns for mechanical, electrical, and software teams operating at structurally different natural iteration speeds.

```mermaid
gantt
    dateFormat  X
    title Discipline Cadence Alignment Over One PI (svg_diagram)
    axisFormat %s
    section Software
    Sprint 1 :s1, 0, 2
    Sprint 2 :s2, after s1, 2
    Sprint 3 :s3, after s2, 2
    Sprint 4 :s4, after s3, 2
    section Electrical
    PCB Rev A design    :e1, 0, 3
    PCB Rev A fab+test   :e2, after e1, 3
    PCB Rev B (if needed) :e3, after e2, 2
    section Mechanical
    CAD design sprint   :m1, 0, 2
    Fabrication run     :m2, after m1, 4
    Assembly + fit check :m3, after m2, 2
```

### The Core Problem Restated

As established under the fundamental challenges of agile in physical product development, software can iterate in hours, PCB fabrication typically takes days to weeks per revision, and mechanical fabrication similarly spans days to weeks depending on method. Forcing all three into one identical Sprint length either truncates hardware work artificially or leaves it perpetually "incomplete" relative to a Sprint boundary it was never realistically going to meet.

**Key Points**

- The goal of synchronization is not to make all disciplines iterate at the same speed — that is not achievable without either slowing software down or fabricating hardware faster than physically possible — but to establish shared checkpoints where disciplines' independently-paced work is deliberately reconciled.
- This distinguishes *synchronization* from *unification*: LeSS's single-shared-Sprint model achieves unification (one cadence for all teams), which works well when disciplines are cadence-compatible but is a poor fit here; SAFe's PI structure achieves synchronization at a wider interval while permitting sub-cadence variation within it, which is generally the better-fitting pattern for this specific challenge.

### Pattern 1: Nested Cadences Under a Shared Outer Boundary

Each discipline runs its own internal cadence, sized to its natural iteration speed, nested inside a shared outer synchronization boundary (a Program Increment or equivalent) at which all disciplines reconcile.

```mermaid
flowchart TD
    PI[Shared PI Boundary - 8-12 weeks] --> SW[Software: 4-6 Sprints,<br/>2 weeks each]
    PI --> FW[Firmware: 4-6 Sprints,<br/>2 weeks each]
    PI --> EE[Electrical: 1-2 fabrication cycles,<br/>3-6 weeks each]
    PI --> ME[Mechanical: 1-2 fabrication cycles,<br/>3-6 weeks each]
    SW --> Sync[PI Boundary: All disciplines<br/>reconcile and re-plan]
    FW --> Sync
    EE --> Sync
    ME --> Sync
```

**Key Points**

- Software and firmware teams retain their native short Sprint cadence internally (as established under decoupling software iteration speed), while mechanical and electrical teams work in whatever internal cycle their fabrication process naturally supports — the PI boundary is where these independently-timed cycles are made visible to each other and re-planned jointly, echoing PI Planning's Program Board mechanism discussed under program-level planning.
- This pattern directly extends SAFe's ART/PI structure without requiring a full SAFe adoption — an organization using a lighter coordination model (per choosing a scaling framework) can still borrow the nested-cadence pattern specifically because it addresses this discipline-cadence-mismatch challenge more directly than LeSS's unified-Sprint default.
- The PI-equivalent boundary length should be chosen to comfortably contain at least one full iteration of the slowest relevant discipline's natural cycle — an 8-12 week PI containing a 3-6 week mechanical fabrication cycle allows a mechanical team to complete and report on at least one meaningful iteration within the boundary, rather than always being mid-cycle at every checkpoint.

### Pattern 2: Milestone-Driven Checkpoints Instead of Fixed-Length Cadence

Rather than nesting fixed-length cycles, some programs synchronize disciplines around named physical milestones (design freeze, first fabrication run, integration test, field validation) that are scheduled based on actual fabrication lead times rather than forced into a calendar-fixed cadence.

**Key Points**

- This pattern trades cadence predictability (knowing exactly when the next checkpoint occurs) for cadence realism (checkpoints occur when the underlying physical work is actually ready to support them) — a genuine trade-off rather than a strict improvement, since milestone-driven checkpoints are harder to plan business/stakeholder communication around than a fixed calendar cadence.
- [Inference: milestone-driven checkpoints tend to fit early-stage programs with significant design uncertainty better, where forcing a fixed cadence onto genuinely unpredictable fabrication lead times produces false precision; fixed nested cadences tend to fit later-stage programs where fabrication lead times have stabilized enough to plan around reliably.]
- A hybrid is common in practice: a fixed outer PI-equivalent cadence for planning and business communication purposes, with milestone-driven sub-checkpoints tracked within it for the actual physical work — the fixed cadence provides predictability for stakeholders while the milestone tracking provides realism for the engineering teams doing the physical work.

### Pattern 3: Software/Firmware Sprint Review Decoupled From Physical Integration Demo

As discussed under program-level planning's treatment of the System Demo, a robotics ART commonly cannot demonstrate full physical integration on every Sprint's cadence. The direct application here is explicitly splitting the review/demo cadence itself:

```mermaid
flowchart LR
    A[Sprint 1 Review:<br/>Software/firmware demo<br/>in simulation] --> B[Sprint 2 Review:<br/>Software/firmware demo<br/>in simulation]
    B --> C[Sprint 3 Review:<br/>Software/firmware demo<br/>in simulation]
    C --> D[Sprint 4 Review:<br/>Full physical integration demo<br/>- aligned to hardware availability]
```

**Key Points**

- Software and firmware teams hold Sprint reviews on their native cadence, demonstrating progress against the HAL fakes and simulation environments discussed under decoupling software iteration speed, without waiting on physical hardware to be ready.
- A separate, less frequent physical integration demo is scheduled specifically when hardware reaches a state supporting it — decoupling review cadence from demo cadence prevents software/firmware teams' review rhythm from being held hostage to hardware's slower pace, while still preserving a genuine physical-integration checkpoint at a realistic interval.
- This is a direct, practical instantiation of the "decide as late as possible" principle applied to *scheduling* rather than design: the physical demo's exact timing is deferred until hardware readiness is actually known, rather than committed to a fixed calendar slot that fabrication delay would then force to slip.

### Handling Fabrication Cycle Overruns

Physical fabrication cycles are inherently less predictable than software Sprints — a fabrication run can fail, requiring a repeat cycle, in a way a software Sprint's "did the code compile" analog rarely does at comparable frequency.

**Key Points**

- Because mechanical/electrical cycles are nested independently (Pattern 1) rather than forced to complete within a software-length Sprint, a fabrication overrun primarily affects that discipline's own next internal cycle, not the software/firmware teams' ongoing Sprint cadence — this containment is a direct benefit of nesting cadences rather than unifying them.
- The PI-equivalent boundary is where an overrun's downstream impact becomes visible and is explicitly re-planned — consistent with the Program Board's dependency-tracking role discussed under program-level planning, an overrun shows up as a dependency line whose upstream milestone has slipped, prompting a deliberate re-sequencing decision rather than a silent schedule slip discovered only when a dependent team is unexpectedly blocked.
- [Inference: building explicit schedule buffer into the outer PI-equivalent boundary — beyond what any single discipline's estimated cycle length would suggest — is a common practical mitigation for this unpredictability, though the appropriate buffer size is program- and fabrication-process-specific rather than a fixed standard.]

### A Concrete Synchronization Schedule Example

**Example**

A robotics program with a 10-week PI-equivalent boundary, five 2-week software/firmware Sprints, and mechanical/electrical fabrication cycles of roughly 4 weeks each:

| Week | Software/Firmware | Mechanical/Electrical | Sync Event |
| --- | --- | --- | --- |
| 0 | PI Planning: joint | PI Planning: joint | Interface contracts confirmed |
| 1-2 | Sprint 1 (vs. HAL fake) | Fabrication cycle 1 begins | — |
| 3-4 | Sprint 2 (vs. HAL fake) | Fabrication cycle 1 continues | — |
| 5 | — | Fabrication cycle 1 complete | Mid-PI checkpoint: hardware available |
| 5-6 | Sprint 3 (HIL validation begins) | Fabrication cycle 2 (refinements) begins | — |
| 7-8 | Sprint 4 (HIL validation) | Fabrication cycle 2 continues | — |
| 9-10 | Sprint 5 (final integration) | Fabrication cycle 2 complete | Full physical integration demo, I&A workshop |

**Key Points**

- Software/firmware Sprints 1-2 proceed entirely against the HAL fake, unblocked by fabrication cycle 1's progress, directly applying the decoupling mechanisms already established.
- The mid-PI checkpoint at week 5 is where fabrication cycle 1's physical output becomes available and HIL validation can begin — this is a milestone-driven sync point (Pattern 2) nested within the fixed 10-week PI boundary (Pattern 1), illustrating the hybrid approach as a concrete, practical structure rather than an abstract compromise.

**Next Steps**

- Buffer sizing heuristics for fabrication cycle unpredictability within a fixed PI boundary
- Mid-PI checkpoint design for hardware-availability-driven validation onset
- Program Board dependency-line tracking specific to fabrication cycle overruns
- Choosing between milestone-driven and fixed-cadence synchronization for a program's maturity stage
- Physical integration demo scheduling and stakeholder communication practices
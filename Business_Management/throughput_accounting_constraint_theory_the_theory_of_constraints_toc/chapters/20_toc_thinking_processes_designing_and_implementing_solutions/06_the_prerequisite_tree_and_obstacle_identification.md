## The Prerequisite Tree and Obstacle Identification


### Overview

The **Prerequisite Tree (PRT)** is the Theory of Constraints Thinking Process tool used to convert a validated injection — one that has survived Future Reality Tree sufficiency testing and Negative Branch Reservation trimming — into a concrete, sequenced implementation plan. Its specific purpose is to address **Layer 5 of the Six Layers of Resistance to Change**: doubt that known practical obstacles can actually be overcome, even when the solution itself is accepted as sound. Rather than treating "we can't do this because of X" as a reason to abandon the injection, the Prerequisite Tree treats each obstacle as a problem to be solved in its own right, defining a specific **intermediate objective (IO)** that neutralizes each obstacle, and sequencing these intermediate objectives into an ordered path toward full implementation.

### Key Points

- **The Prerequisite Tree assumes obstacles are real and worth taking seriously**, rather than treating stated obstacles as excuses or resistance to be argued away. Each obstacle earns its own intermediate objective rather than being dismissed.
- **Every obstacle must be paired with exactly one corresponding intermediate objective** that, if achieved, neutralizes that specific obstacle — this one-to-one pairing is the tree's core structural discipline.
- **Intermediate objectives are sequenced by dependency, not by preference or convenience.** Some IOs must be achieved before others become possible; the tree makes these dependencies explicit rather than leaving them implicit in a flat task list.
- **The Prerequisite Tree does not question whether the injection should be done — that question was already settled by the Evaporating Cloud and Future Reality Tree.** Its scope is strictly "how do we get from here to there," not "should we go there at all."
- **A completed Prerequisite Tree functions as a credible, obstacle-tested implementation roadmap**, which is often what converts remaining Layer 5 skepticism into practical confidence, since it demonstrates that specific, known obstacles have already been thought through rather than left for later.

### Structural Elements of a Prerequisite Tree

| Element | Description |
| --- | --- |
| Objective | The final implemented state of the injection — the end goal of the tree |
| Obstacles | Specific, named reasons the objective cannot be achieved directly and immediately |
| Intermediate Objectives (IOs) | The specific state that must be achieved to overcome each obstacle |
| Sequence/dependency arrows | Connections showing which IOs must precede others |

### Step-by-Step Method for Building a Prerequisite Tree

#### Step 1: State the Objective Precisely

Restate the validated injection as a clear end-state objective — the condition that exists once implementation is complete (e.g., "Drum-Buffer-Rope scheduling is fully operating at the finishing department, replacing the prior local-efficiency-based scheduling method").

#### Step 2: Elicit Every Known Obstacle

Ask stakeholders directly: "What stands in the way of achieving this objective right now?" Obstacles should be collected broadly and specifically — vague obstacles ("resistance," "lack of resources") should be pressed for specificity ("the scheduling software does not currently support buffer-based prioritization" is a usable obstacle; "resistance" is not).

This step deliberately mirrors the proactive negative-branch search in Future Reality Tree construction: obstacles are actively solicited rather than only noted when they arise unprompted, and stakeholders raising Layer 5 concerns are treated as a primary source of obstacle information rather than as resistance to be managed.

#### Step 3: Convert Each Obstacle into an Intermediate Objective

For each obstacle, state the specific condition that, if achieved, would neutralize it. The intermediate objective is not the obstacle's opposite stated vaguely ("more resources") — it is the specific achievable state that removes the obstacle ("the scheduling software's buffer-management module is configured and tested for the finishing department's buffer zones").

#### Step 4: Identify Dependencies Between Intermediate Objectives

Determine which IOs must be completed before others can begin. Some obstacles can be addressed in parallel; others have a strict prerequisite relationship (e.g., staff cannot be trained on a new scheduling interface before the interface itself is configured).

#### Step 5: Sequence the Intermediate Objectives into an Ordered Path

Arrange the IOs, respecting dependencies, into the shortest practical sequence from the current state to the final objective. This sequence becomes the implementation roadmap.

#### Step 6: Validate the Completeness of the Obstacle List

Before finalizing, check whether any additional obstacles emerge once the sequence is visualized — sequencing sometimes reveals a dependency gap (an IO presumed but not explicitly stated) that was not obvious when obstacles were listed individually.

### Illustrative Diagram: Prerequisite Tree Structure

```mermaid
flowchart BT
    OBJ[Objective: Drum-Buffer-Rope<br/>scheduling fully operating<br/>at finishing department]

    O1[Obstacle: Scheduling software<br/>lacks buffer-based<br/>prioritization capability]
    O2[Obstacle: Supervisors are<br/>trained only on prior<br/>efficiency-based scheduling]
    O3[Obstacle: Existing performance<br/>metrics still reward<br/>non-constraint utilization]

    IO1[IO: Buffer-management module<br/>configured and tested]
    IO2[IO: Supervisors trained on<br/>buffer-based scheduling<br/>and rationale]
    IO3[IO: Performance metrics<br/>revised to schedule<br/>adherence basis]

    IO1 --> IO2
    IO3 -.can proceed in parallel.-> IO2
    IO2 --> OBJ
    IO3 --> OBJ

    O1 -.neutralized by.-> IO1
    O2 -.neutralized by.-> IO2
    O3 -.neutralized by.-> IO3

    style OBJ fill:#9cf,stroke:#333
    style O1 fill:#f96,stroke:#333
    style O2 fill:#f96,stroke:#333
    style O3 fill:#f96,stroke:#333
```

### Example: Prerequisite Tree for a Batch-Sizing and Metrics Injection

**Validated injection (from prior Future Reality Tree and Negative Branch Reservation work)**: apply large-batch scheduling only at the constraint; reduce non-constraint batch sizes to match constraint consumption; replace standalone non-constraint utilization reporting with schedule-adherence reporting.

**Obstacles elicited from stakeholders**:

1. "Our ERP system currently calculates and displays batch-size recommendations based on a fixed economic-order-quantity formula applied uniformly to all resources; it does not distinguish constraint from non-constraint resources."
2. "Supervisors have no established process for interpreting or reporting schedule adherence — only utilization percentage currently exists as a tracked field."
3. "Finance's month-end reporting package currently pulls from the utilization field for departmental cost variance analysis; removing it affects a reporting process outside the immediate scheduling change."

**Corresponding intermediate objectives**:

1. IO: "ERP batch-size logic is reconfigured (or supplemented with a manual override process) to apply differentiated batch policy by resource type."
2. IO: "A schedule-adherence tracking field and reporting process are defined, tested, and made visible to supervisors."
3. IO: "Finance's month-end reporting package is updated to source cost-variance analysis from an alternative, agreed metric before the utilization field is retired."

**Sequencing**: IO1 (ERP reconfiguration) has no dependency on the others and can begin immediately; IO2 (schedule-adherence tracking) depends on IO1 being at least partially functional, since adherence tracking requires the differentiated schedule to exist; IO3 (Finance reporting update) can proceed in parallel with IO1 and IO2, since it is administratively separate, but must be complete before the utilization metric is fully retired, to avoid disrupting Finance's existing process.

**Resulting sequence**: IO1 begins immediately; IO3 begins in parallel; IO2 begins once IO1 reaches a usable state; final objective (full DBR operation with revised metrics) is reached once IO2 and IO3 are both complete.

### Illustrative Diagram: Sequenced Implementation Path

```mermaid
flowchart LR
    START[Current State] --> IO1[IO1: ERP batch-size<br/>logic reconfigured]
    START --> IO3[IO3: Finance reporting<br/>package updated]
    IO1 --> IO2[IO2: Schedule-adherence<br/>tracking defined<br/>and tested]
    IO2 --> OBJ[Objective: DBR fully<br/>operating with<br/>revised metrics]
    IO3 --> OBJ
    style OBJ fill:#9cf,stroke:#333
```

### Common Pitfalls in Building a Prerequisite Tree

- **Treating stated obstacles as excuses rather than legitimate planning input.** Dismissing an obstacle instead of converting it into an intermediate objective leaves a real barrier unaddressed, risking implementation failure that then gets misattributed to "resistance" rather than to unresolved practical planning.
- **Stating intermediate objectives too vaguely to be actionable.** "Improve training" is not a usable IO; "supervisors complete a defined two-hour session on buffer-based scheduling, verified by a short competency check" is specific enough to plan around and confirm as complete.
- **Missing dependencies between intermediate objectives**, producing a sequence that attempts parallel work on IOs that actually require one another, leading to rework or stalled progress once the missing dependency becomes apparent mid-implementation.
- **Stopping obstacle elicitation too early.** Obstacles surfaced only from the group building the injection (rather than from the people who will actually implement it day to day) frequently miss operationally significant barriers, such as downstream reporting dependencies that are not visible to the original planning group.
- **Confusing the Prerequisite Tree with re-litigating the original decision.** Because the tree's scope is strictly implementation sequencing, obstacle discussions that drift back into "should we even do this" indicate that Layer 1-4 resistance was not actually fully resolved before reaching this stage, not that the Prerequisite Tree itself has failed.

### Relationship to the Transition Tree

Once a Prerequisite Tree establishes the sequence of intermediate objectives, a **Transition Tree** is often used as a further refinement, detailing the specific actions, responsible individuals, and expected immediate effects needed to achieve each intermediate objective in turn — effectively a more granular, action-by-action execution plan built on top of the Prerequisite Tree's higher-level sequence. [Inference: the degree of granularity added by a Transition Tree versus what is captured directly in an expanded Prerequisite Tree varies across TOC practitioners and implementations.]

### Next Steps

- Transition Tree: granular action sequencing built on a completed Prerequisite Tree
- The Six Layers of Resistance to Change: using the PRT specifically to address Layer 5
- Future Reality Tree and Negative Branch Reservation: producing the validated injection a PRT sequences
- Common change management failure modes: consequences of an incomplete or skipped obstacle analysis
- Gaining buy-in through the Thinking Processes: collaborative obstacle elicitation techniques
- Building a culture of ongoing improvement: reusing PRT discipline across successive constraint cycles
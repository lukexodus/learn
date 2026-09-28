## Combining TOC with Iterative Development Practices

### Overview

Iterative development practices — Scrum, Kanban, and related Agile methodologies — and Theory of Constraints share a common ancestry in flow-based systems thinking but arrive at overlapping conclusions from different starting points. Kanban in particular formalizes WIP limits, pull-based scheduling, and continuous flow measurement, all of which are directly compatible with, and in several respects a specific implementation of, TOC's subordination and buffer-management logic. Scrum's fixed-length sprints and Kanban's continuous-flow model each interact differently with TOC's Five Focusing Steps, and combining the frameworks effectively requires understanding where they reinforce each other and where their underlying assumptions diverge.

### Key Points

- Kanban's core mechanism — explicit WIP limits per column — is functionally a decentralized, per-stage approximation of TOC's constraint-protection logic, capping input to any stage at its sustainable capacity rather than requiring a single global drum schedule.
- Scrum's sprint boundary acts as a batch-release mechanism, which is structurally different from TOC's continuous drum-paced release and can either mask or exacerbate constraint visibility depending on how sprint planning accounts for the actual constraint.
- Retrospectives and iterative process improvement (a defining feature of Agile methodologies) provide a natural, already-existing organizational cadence for running the "identify constraint → repeat" cycle of the Five Focusing Steps, if teams explicitly incorporate constraint-focused questions into that cadence.

### Kanban and TOC: Structural Alignment

Kanban board columns represent pipeline stages, and Kanban's foundational practice of setting an explicit WIP limit per column is a close practical analog to TOC's subordination principle: no stage is allowed to pull in more work than it — or more precisely, the downstream constraint — can absorb.

$$\text{WIP Limit}_{stage} \leq \text{Capacity}_{constraint}$$

When WIP limits are set correctly across a Kanban board, the system self-regulates in a manner similar to a rope: a stage cannot pull new work from its upstream neighbor if doing so would exceed its own WIP limit, which — if limits are set with the actual constraint's capacity in mind — prevents upstream stages from flooding the constraint with more work than it can process, mirroring TOC's rope mechanism without requiring an explicitly modeled drum schedule.

**Where Kanban and TOC diverge in practice:**

- Kanban WIP limits are typically set per-column based on local team judgment and iterative tuning, whereas TOC's rope is explicitly derived from the identified system constraint's capacity — a Kanban board with WIP limits set independently at every column, without reference to which column is the actual constraint, can still allow the constraint to be flooded if a non-constraint column's limit is set too generously relative to the constraint's true capacity.
- TOC's buffer management (Green/Yellow/Red zones) provides an explicit, quantified urgency signal tied to a target completion date; Kanban's WIP-limit-and-pull mechanism regulates flow but does not, by itself, provide the same forward-looking due-date protection signal unless supplemented with additional metrics (e.g., aging work-in-process charts, service-level expectations).

### Scrum and TOC: Structural Tension

Scrum's fixed-length sprint (commonly one to four weeks) batches planning, commitment, and review into a periodic cadence, which interacts with TOC's constraint-focused logic in ways that can help or hinder depending on implementation:

**Where Scrum can obscure the constraint:**

- Sprint planning that allocates work per team/individual based on story-point capacity estimates, without explicit reference to which team or role is the actual cross-team constraint, can result in the constrained resource being assigned a full sprint's worth of "fair share" work — consistent with local optimization (each team is individually "full") but potentially inconsistent with TOC's principle that only the constraint's capacity should set the overall throughput ceiling.
- If a sprint commits work across multiple teams without recognizing a shared, contended resource (e.g., one QA engineer supporting several Scrum teams), each team's individual sprint may appear on-track locally while the actual shared constraint prevents any of them from truly completing their commitments — a multi-team analog of the resource contention discussed under Critical Chain Project Management.

**Where Scrum's cadence supports TOC:**

- The sprint retrospective is a natural, pre-existing forum for periodically re-running constraint identification: explicitly asking "which stage or resource limited how much we could complete this sprint" as a standing retrospective question operationalizes the "repeat" step of the Five Focusing Steps within an already-adopted ceremony.
- Sprint velocity trends, if tracked per contributing sub-team or resource type rather than only in aggregate, can reveal a persistent, disproportionate drag from one specific role or team — the same WIP-accumulation signal used in general pipeline constraint identification.

### Diagram: TOC Concepts Mapped onto Iterative Practice Structures

```mermaid
flowchart TD
    subgraph Kanban_TOC_Alignment (svg_diagram)
        A1[WIP Limit per Column] -->|functions as| B1[Rope: paces upstream release]
        C1[Aging WIP / Cycle Time Charts] -->|functions as| D1[Buffer Status Signal]
        E1[Constraint Column Identified via Queue Buildup] -->|informs| A1
    end

    subgraph Scrum_TOC_Tension_and_Support (svg_diagram)
        F1[Sprint Planning by Team Capacity] -->|risk: masks| G1[Cross-Team Shared Constraint]
        H1[Sprint Retrospective] -->|opportunity: operationalizes| I1[Five Focusing Steps - Repeat]
        G1 -->|if surfaced in| H1
    end
```

### Practical Integration Approach

**Step 1 — Identify the constraint before configuring the board or sprint structure.**

Apply the same pipeline-wide flow measurement (cumulative flow diagrams, cycle time by stage, queue length) used in general constraint identification, across the full iterative-development pipeline (backlog refinement, development, review, test, deployment), regardless of whether the team uses Scrum or Kanban.

**Step 2 — Configure WIP limits or sprint capacity around the identified constraint, not per-column/per-team local judgment alone.**

In Kanban, set the constrained column's WIP limit at its true sustainable capacity, and set upstream columns' WIP limits low enough that they cannot accumulate faster than the constraint can absorb — directly implementing the rope. In Scrum, ensure sprint planning explicitly accounts for the constrained resource/role's true capacity across all teams it supports, rather than allowing each team to plan independently as though that resource is dedicated solely to them.

**Step 3 — Use existing iterative ceremonies to run buffer management and the "repeat" step.**

- Daily standups can surface real-time buffer status (is a blocking dependency on the constrained resource at risk of consuming available schedule slack) rather than only reporting individual task status.
- Retrospectives explicitly ask which stage or resource limited throughput this iteration, followed by an explicit decision on exploitation, subordination, or elevation action for the next iteration — converting the retrospective into a recurring instantiation of the Five Focusing Steps rather than a general-purpose complaint/appreciation session.

**Step 4 — Protect the constraint from local-optimization pressure inherent in iteration-level metrics.**

Velocity, story points completed, and sprint burndown are local, activity-oriented, iteration-scoped metrics; ensure these are not used to pressure non-constraint teams into accelerating work that will only accumulate as WIP in front of the actual constraint, consistent with TOC's general caution against optimizing non-constraint local efficiency.

### Worked Example: Combining Kanban WIP Limits with Constraint-Informed Sequencing

A software team's Kanban board has five columns: Backlog, Development, Code Review, QA, Deploy. Flow measurement identifies Code Review as the constraint (queue before Code Review grows persistently across cycles, as in general pipeline constraint identification).

| Column | WIP Limit Before Constraint-Aware Tuning | WIP Limit After Constraint-Aware Tuning |
| --- | --- | --- |
| Development | 8 | 4 (reduced to match Code Review's absorption rate) |
| Code Review | 3 | 3 (unchanged — this is the constraint; protect, don't restrict, its own throughput) |
| QA | 6 | 6 (unchanged — has slack capacity relative to Code Review) |

Reducing the Development WIP limit does not slow down actual code-writing capability; it prevents Development from pulling more work into progress than Code Review can absorb, which — per TOC's subordination logic — reduces work-in-process inventory and shortens overall cycle time without reducing throughput, since throughput was never bound by Development's capacity in the first place.

### Common Pitfalls

- **Setting WIP limits independently per column without reference to the identified constraint**: This is the most common way Kanban implementations fail to realize the TOC alignment described above — WIP limits chosen by local team comfort rather than by the constraint's actual capacity can still allow constraint flooding or unnecessary upstream throttling.
- **Sprint capacity planning that ignores shared cross-team resources**: Scrum's team-scoped planning unit can structurally hide a cross-team constraint (a single shared specialist or shared environment) unless portfolio-level or cross-team capacity planning explicitly surfaces it, echoing the multi-project drum-resource concept from Critical Chain Project Management.
- **Treating velocity as a throughput proxy without verifying it reflects the true constraint's pace**: A team can show stable or improving velocity in its own local metrics while overall multi-team delivery throughput remains capped by an unaddressed shared constraint elsewhere in the pipeline.
- **Using retrospectives only for process sentiment, not constraint identification**: Retrospectives are a natural home for the "repeat" step of the Five Focusing Steps, but only if the specific, data-grounded question of what limited throughput this iteration is asked explicitly rather than left implicit in general discussion.

**Related Topics**

- Constraint identification in development pipelines
- Applying Critical Chain to software project timelines
- Buffer management and aging work-in-process charts
- Multi-project resource contention and portfolio-level drum resources
- Historical tensions between TOC, Lean, and Six Sigma communities
- Pull-based scheduling as an implementation of the TOC rope mechanism
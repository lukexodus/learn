## Applying Constraint Thinking to Scrum Sprint Planning

### Overview

Scrum's sprint planning ceremony allocates a fixed-length iteration's worth of work across a team based on estimated capacity, typically measured in story points or similar relative-effort units. Applied without constraint thinking, this allocation process treats team capacity as the binding limit and distributes work accordingly — a form of local optimization that can look successful at the team level (a "full," well-planned sprint) while leaving the actual cross-team or cross-role constraint unaddressed or even worsened. Constraint thinking inserted into sprint planning changes the fundamental planning question from "how much can this team commit to this sprint?" to "what is the actual system constraint, and does this sprint's plan protect and align with it?"

### Key Points

- Standard sprint planning is **team-scoped**: it optimizes for a single Scrum team's velocity and capacity, which is a natural fit for TOC's subordination logic only if that team happens to contain, or is directly adjacent to, the true system constraint — otherwise, team-scoped planning can systematically miss a constraint that spans multiple teams.
- Constraint-aware sprint planning requires knowing, before planning begins, whether the constraint sits inside this team, is a shared resource across multiple teams, or is a downstream/upstream dependency outside the sprint's nominal scope entirely.
- Velocity and burndown, Scrum's primary planning and tracking metrics, are local activity metrics; they do not by themselves indicate whether a sprint's completed work increased actual cross-team throughput, echoing the general distinction between activity metrics and true throughput metrics.

### Why Standard Sprint Planning Can Miss the Constraint

Sprint planning traditionally proceeds by estimating each backlog item's effort, summing accepted items against the team's known velocity, and committing to a sprint backlog that "fills" the team's estimated capacity. This process implicitly assumes the planning team's own capacity is the relevant limiting factor for the value being delivered. Two common conditions violate this assumption:

- **A shared, cross-team constraint resource**: If a single specialist role (e.g., one security reviewer, one database migration engineer, one UX researcher) supports several Scrum teams, each team's sprint planning in isolation may fully account for its own capacity while ignoring that the shared specialist cannot actually service every team's full sprint commitment simultaneously — each team's plan can appear internally consistent and "full" while the aggregate demand on the shared resource exceeds what it can deliver.
- **A downstream non-development constraint**: If the actual system constraint is not inside the development team at all but downstream (e.g., a QA/release capacity limit, an approval-board cadence, a production deployment window), a sprint plan optimized purely around development capacity can produce more "done" work each sprint than the downstream constraint can absorb — increasing work-in-process ahead of the constraint without increasing the rate at which value is actually delivered to production or to users.

### Diagram: Team-Scoped Planning vs. Constraint-Aware Planning

```mermaid
flowchart TD
    subgraph Standard_Team_Scoped_Planning (svg_diagram)
        A1[Team A Sprint Plan - full capacity] --> C1[Shared Specialist]
        B1[Team B Sprint Plan - full capacity] --> C1
        C1 --> D1[Bottleneck: specialist cannot serve both plans]
    end

    subgraph Constraint_Aware_Planning (svg_diagram)
        A2[Team A Sprint Plan - capped by specialist allocation] --> C2[Shared Specialist - CONSTRAINT]
        B2[Team B Sprint Plan - capped by specialist allocation] --> C2
        C2 --> D2[Both plans realistic and achievable]
    end

    classDef constraint fill:#f96,stroke:#333,stroke-width:2px;
    class C1,C2 constraint;
```

### Applying the Five Focusing Steps Within Sprint Planning

**1. Identify — before planning, not during it**

Constraint identification should precede sprint planning as a standing input, not be discovered mid-sprint when a bottleneck causes stories to stall. This requires the same flow-measurement approach used in general pipeline constraint identification (cumulative flow diagrams, cycle time by stage, cross-team queue tracking) applied at a scope wider than a single team's board — specifically checking for shared resources and downstream capacity limits that a single team's own metrics would not surface.

**2. Exploit — protect the constraint's time during planning conversations**

If the constraint is a shared specialist, sprint planning across the teams that depend on that specialist should explicitly reserve and sequence their time first, before other work is planned around them — analogous to scheduling the drum first and deriving everything else from that schedule. If the constraint is a downstream release/QA capacity limit, sprint planning should size the sprint's committed work to the release capacity's absorption rate, not to development's own raw velocity.

**3. Subordinate — let non-constraint teams' plans flex around the constraint**

Teams that are not the constraint should be willing to accept a sprint plan that looks locally "less full" than their raw velocity would allow, if that is what protecting the shared constraint requires — this is a direct, sometimes organizationally uncomfortable, application of subordination, since it may look like the team is committing to less than it's capable of.

**4. Elevate — treat capacity requests as constraint-elevation decisions**

A request for additional headcount, tooling, or process change to relieve chronic sprint-planning conflict around a shared resource should be evaluated as a constraint-elevation investment (with the corresponding TOC discipline of confirming exploitation and subordination have first been exhausted), not simply granted or denied based on which team complains loudest.

**5. Repeat — reassess before every planning cycle, not once**

Because team composition, shared-resource allocation, and downstream capacity can change between sprints, the constraint check in Step 1 should be a standing input to each planning cycle, not a one-time diagnostic performed at program inception.

### Worked Example: Multi-Team Sprint Planning Around a Shared QA Constraint

Three Scrum teams (Checkout, Search, Account) each plan two-week sprints independently. A single QA engineer supports manual exploratory testing for all three teams before any release. Historical data shows this QA engineer can thoroughly test approximately 12 story points' worth of net-new functionality per sprint, across all three teams combined.

| Planning Approach | Checkout Plan | Search Plan | Account Plan | Total QA Demand | Outcome |
| --- | --- | --- | --- | --- | --- |
| Standard (team-scoped) velocity-based | 10 points | 8 points | 9 points | 27 points | QA cannot service 27 points; work piles up untested, sprint "done" definitions are compromised or testing slips into the next sprint |
| Constraint-aware | 5 points | 4 points | 3 points | 12 points | Each team commits to a smaller sprint, but QA can fully service all committed work; genuinely "done" (tested) output matches the constraint's real capacity |

The constraint-aware plan produces a smaller headline commitment per team, which can initially look like reduced productivity by each team's own velocity metric — but the standard plan's larger headline commitment was never actually achievable at the "done" (fully tested) standard, meaning its apparent higher throughput was illusory work-in-process accumulation rather than genuine delivered value.

### Adjusting Standard Scrum Metrics for Constraint Awareness

| Standard Scrum Metric | Constraint-Aware Adjustment |
| --- | --- |
| Team velocity (points completed per sprint) | Track alongside constraint-resource utilization; rising team velocity with flat or declining constraint-adjusted throughput signals accumulating WIP, not real progress |
| Sprint burndown | Supplement with a constraint-resource burndown (e.g., QA hours consumed vs. available) so the team sees whether the bottleneck, not just their own tasks, is on track |
| Sprint commitment / capacity | Derived from the binding constraint's capacity when a cross-team or downstream constraint exists, not from the planning team's own velocity alone |
| Retrospective questions | Explicitly ask which resource or stage limited how much fully-done work the sprint could produce, operationalizing the "repeat" step within the existing ceremony |

### Common Pitfalls

- **Optimizing each team's sprint plan in isolation when a shared resource constraint exists**: This is the single most common way constraint thinking is absent from otherwise well-run Scrum implementations — each team's plan can pass every local Scrum health check (realistic velocity, clear acceptance criteria, groomed backlog) while the aggregate plan across teams is structurally infeasible.
- **Treating a smaller, constraint-aware sprint commitment as a productivity regression**: Stakeholders and even Scrum teams themselves may resist deliberately smaller commitments that reflect the real constraint's capacity, perceiving this as reduced ambition rather than increased realism — the throughput accounting lens here is that a smaller genuinely-completed commitment represents more real delivered value than a larger nominally-completed but actually-blocked one.
- **Mistaking velocity increases for throughput increases when the constraint is elsewhere**: A development team's rising velocity, if the actual system constraint is downstream (QA, release approval, deployment capacity), does not translate into faster value delivery and may simply increase WIP sitting in front of the unaddressed constraint.
- **Running constraint identification once at program kickoff and never revisiting it**: As team composition, staffing, and shared-resource allocation shift over a program's lifetime, a constraint identified at kickoff may no longer be accurate; sprint planning that continues to be structured around a stale constraint assumption can misallocate subordination effort toward a resource that is no longer actually binding.

**Related Topics**

- Comparing Kanban pull systems with Drum-Buffer-Rope
- Constraint identification in development pipelines
- Combining TOC with iterative development practices
- Applying Critical Chain to software project timelines
- Multi-project resource contention and portfolio-level drum resources
- Throughput Accounting metrics adapted for software delivery value streams
## Stakeholder Communication and Roadmap Management

### Overview

Stakeholder communication and roadmap management in agile robotics addresses how programs represent progress, uncertainty, and future plans to audiences with different needs — executives funding the program, customers awaiting delivery, and engineering teams executing sprints — when a significant fraction of the roadmap's schedule risk originates outside the engineering team's direct control (fabrication lead times, supplier delivery, certification timelines). Roadmaps built on pure software-agile conventions tend to either overpromise (ignoring hardware lead-time risk) or become so hedged with caveats that stakeholders lose confidence in them; effective practice adapts roadmap communication to reflect hardware's genuinely different uncertainty profile without abandoning agile's commitment to iterative, evidence-based planning.

### Why Robotics Roadmap Communication Differs from Pure Software

**Key Points**

- A pure software roadmap can typically absorb schedule uncertainty through reprioritization — if a feature slips, another equally-ready feature can often be substituted; a hardware milestone frequently cannot be substituted, since it depends on a specific physical deliverable with no equivalent alternative ready in parallel
- Stakeholders funding hardware programs (executives, customers, government program offices) often require milestone-based reporting conventions inherited from traditional program management, which sit uneasily alongside agile's preference for continuously evolving backlogs rather than fixed milestone dates
- Hardware roadmap commitments carry asymmetric downside risk: overpromising a software feature typically costs reputation; overpromising a hardware milestone can cost the stakeholder relationship or contractual penalties if physical delivery genuinely cannot be pulled forward once a supplier delay is baked in

### Roadmap Representation: Confidence-Based Horizons

**Key Points**

- Rather than presenting a single flat timeline, effective robotics roadmaps commonly use a tiered confidence structure: near-term milestones (high confidence, based on committed sprints and in-hand hardware) are distinguished visually and verbally from far-term milestones (lower confidence, dependent on not-yet-ordered long-lead components or not-yet-resolved technical risk)
- This mirrors the "now / next / later" roadmap pattern common in software product management, but with the added dimension that "later" items in robotics often carry hardware-specific risk factors (unordered components, unresolved supplier qualification) that should be named explicitly rather than left implicit

```mermaid
flowchart LR
    A[Now: Committed, hardware in-hand] --> B[Next: Planned, hardware ordered]
    B --> C[Later: Directional, hardware/design risk unresolved]
```

### Translating Engineering Status into Stakeholder-Appropriate Language

**Key Points**

- Executive/customer-facing updates should translate engineering-level detail (sprint burndown, specific FMEA line items) into milestone-level status (on track / at risk / delayed, with the driving factor named at a level the audience can act on)
- Where a milestone is at risk due to a hardware dependency, communicating the specific driving factor (e.g., "awaiting a supplier-confirmed ship date" versus "engineering effort behind schedule") is important because the two situations call for entirely different stakeholder actions — the former may warrant supplier escalation support from the stakeholder's side, while the latter is an internal engineering resourcing matter
- A recurring anti-pattern is reporting hardware-driven schedule risk using the same language as engineering effort risk, which obscures from the stakeholder which of the two is actually the limiting factor and removes their ability to help where they actually can (e.g., authorizing an expedited shipping cost)

### Cadence of Stakeholder Communication

| Audience | Typical Cadence | Content Focus |
| --- | --- | --- |
| Executive sponsors | Monthly or per milestone gate | Budget/schedule variance, top risks, decisions needed from them |
| Customer/program office | Per milestone or contractually defined cadence | Milestone status, formal deliverable acceptance, contractual risk items |
| Engineering team (internal) | Daily/per sprint | Detailed technical status, dependency mapping, sprint-level blockers |
| Cross-functional leads | Per sprint or integration sync | Cross-discipline blockers, interface changes, risk register updates |

**Key Points**

- Cadence mismatch is a common source of stakeholder friction: a stakeholder expecting monthly updates who instead receives only sprint-level engineering detail (or vice versa — a stakeholder wanting sprint-level visibility receiving only quarterly summaries) tends to lose confidence in the program's transparency regardless of actual technical progress
- Establishing the communication cadence and content format explicitly at program kickoff, rather than allowing it to be improvised reactively, reduces the likelihood of this mismatch

### Roadmap Change Management

**Key Points**

- When a hardware-driven schedule risk materializes (a supplier delay, a fabrication rework cycle), the roadmap update to stakeholders should include not just the revised date but the specific driving cause and, where applicable, what would be required to recover the original date (e.g., expedited shipping cost, alternate qualified supplier), giving the stakeholder an informed choice rather than only a fait accompli
- Roadmap changes driven by hardware lead time should be distinguished explicitly from roadmap changes driven by scope changes or newly discovered technical risk, since stakeholders typically evaluate these very differently — a lead-time-driven slip is often outside anyone's control, while a scope-driven slip may reflect a decision the stakeholder itself requested

```mermaid
flowchart TD
    A[Schedule Risk Identified] --> B{Driving Cause?}
    B -->|Hardware Lead Time| C[Report cause + recovery options if any]
    B -->|Scope Change| D[Report as explicit trade-off decision]
    B -->|Technical Risk Materialized| E[Report with risk register linkage]
    C --> F[Updated Roadmap Communicated]
    D --> F
    E --> F
```

### Visualizing Roadmap Uncertainty

**Key Points**

- Presenting a single date for a hardware-dependent milestone without an accompanying confidence range or risk flag tends to be interpreted by stakeholders as a firm commitment even when the engineering team intended it as an estimate — explicit uncertainty ranges (e.g., "Q3, with Q4 contingency due to a single-source supplier") communicate risk more accurately than a bare date
- A roadmap swimlane view segmented by discipline (mirroring the dependency-mapping technique used in sprint planning) at a coarser, milestone-level granularity helps stakeholders understand which subsystem is currently gating overall program timing, rather than presenting a single undifferentiated program-level bar

### Common Anti-Patterns

**Key Points**

- **Presenting a single flat roadmap date for hardware-dependent milestones without confidence tiering**: creates a false sense of certainty that a subsequent hardware-driven slip will read as a broken promise rather than a materialized, previously-flagged risk
- **Using identical status language for hardware-driven and engineering-driven schedule risk**: removes the stakeholder's ability to distinguish where they might meaningfully help (e.g., authorizing expedited procurement) from where the issue is purely internal to the engineering team
- **Mismatched communication cadence relative to stakeholder expectations**: either overwhelming an executive audience with sprint-level detail or under-informing a technically engaged stakeholder with only quarterly summaries, both of which erode trust independent of actual program health
- **Improvising communication cadence and format reactively rather than establishing it at program kickoff**: leads to inconsistent reporting that makes trend analysis difficult for stakeholders trying to track program health over time
- **Treating roadmap communication as a one-way broadcast**: omitting an explicit ask (a decision needed, a resource the stakeholder could provide) leaves the stakeholder informed but not engaged as a partner in resolving hardware-driven risk

**Related Topics**

- Adapted agile metrics: velocity, cycle time, and throughput for hardware
- Risk identification for hardware-software co-development
- Budgeting and resourcing iterative hardware development cycles
- Requirements elicitation and management in agile robotics
- Milestone-based stage-gate funding models for hardware programs
- Managing dependencies between disciplines within a sprint
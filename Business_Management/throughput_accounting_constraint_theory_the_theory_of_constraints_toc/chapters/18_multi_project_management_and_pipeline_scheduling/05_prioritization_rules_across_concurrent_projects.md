## Prioritization Rules Across Concurrent Projects

### Overview

Prioritization rules across concurrent projects define the objective, consistently applied criteria multi-project Critical Chain Project Management (CCPM) uses to determine which project's needs take precedence whenever two or more active projects place competing demands on shared organizational attention, shared resources, or the Strategic Resource functioning as the portfolio's cross-project Drum. Rather than resolving competing project demands through informal negotiation, project seniority, or organizational politics, CCPM establishes explicit, buffer-status-based rules so that prioritization decisions remain transparent, defensible, and consistently aligned with protecting the portfolio's overall committed delivery performance.

### Why Explicit Prioritization Rules Are Necessary

**Key Points**

- In any multi-project environment, situations inevitably arise where two or more projects simultaneously require the same scarce input — most critically the Strategic Resource, but also secondary shared resources, management attention, or expedited approval processing — and a decision must be made about which project is served first.
- Without explicit, pre-established rules, these decisions tend to default to whichever project manager advocates most forcefully, whichever project has the most organizationally visible stakeholder, or whichever project happens to have the nearest calendar due date — none of which reliably correlates with which project is actually at greatest risk of missing its committed delivery date.
- Explicit prioritization rules remove this ambiguity by tying the decision to an objective, calculable metric — principally buffer status — that reflects each project's actual current risk level, rather than its organizational visibility or the assertiveness of its advocates.
- [Inference] TOC practitioner guidance generally frames this as a coordination discipline analogous to why single-project CCPM removed individual task-level due-date negotiation in favor of buffer-status tracking: just as individual task prioritization within a project benefits from an objective signal rather than subjective urgency claims, cross-project prioritization benefits from the same kind of objective, portfolio-wide signal.

### The Primary Prioritization Criterion: Buffer Status

**Key Points**

- The dominant prioritization rule in multi-project CCPM is: a project whose buffer status is in the **Red zone** (buffer consumption disproportionately high relative to critical chain progress) takes precedence over a project in the Yellow zone, which in turn takes precedence over a project in the Green zone — regardless of each project's calendar due date, contract value, or organizational visibility.
- Within the same zone, a common secondary rule prioritizes the project with the **more severe relative buffer penetration** (further into the zone, or trending more steeply toward the next zone boundary) — since a project just barely into Red generally represents less acute risk than one deeply into Red with a steep upward trajectory.
- This buffer-status-based ranking is typically visualized using the same Fever Chart or portfolio buffer dashboard used for ongoing project health monitoring, meaning prioritization decisions and routine buffer monitoring draw on the same underlying data rather than requiring a separate prioritization-specific reporting process.

### Prioritization Decision Flow

```mermaid
flowchart TD
    A[Two or more projects
compete for same
shared resource/attention] --> B[Check current buffer
status of each
competing project]
    B --> C{Any project
in Red zone?}
    C -- Yes, one project --> D[Prioritize that
Red-zone project]
    C -- Yes, multiple --> E[Prioritize by relative
buffer penetration/
trajectory severity]
    C -- No Red,
some Yellow --> F[Prioritize most
severe Yellow-zone
project]
    C -- All Green --> G[Apply secondary rule:
e.g. Strategic Resource
schedule / stagger order]
    D --> H[Allocate resource/
attention accordingly]
    E --> H
    F --> H
    G --> H
```

### Secondary and Tie-Breaking Rules

**Key Points**

- When competing projects share similar buffer status (e.g., all comfortably in Green, or tied within the same zone with similar penetration), secondary rules typically apply — commonly, adherence to the pre-established staggered release schedule and the Strategic Resource's existing committed calendar, since disrupting an already-planned Drum schedule to accommodate a lower-urgency request undermines the coordination benefit staggering is designed to provide.
- Some organizations incorporate a distinct **strategic priority** override, reserved explicitly for cases where a project carries organizational significance beyond what buffer status alone reflects (e.g., a flagship client relationship, a regulatory deadline with external consequences) — but TOC practitioner guidance generally treats such overrides as rare, formally authorized exceptions rather than a routine prioritization mechanism, since frequent overriding of buffer-based prioritization erodes the very discipline the rules are meant to provide.
- A well-defined rule set specifies not only which project is prioritized but also what "prioritization" concretely means in context — whether it grants expedited access to the Strategic Resource's next available slot, additional management escalation attention, or reallocation of a secondary shared resource — since ambiguity in what prioritization entails can undermine consistent application even when the ranking itself is clear.

### Prioritization Rules and the Strategic Resource Drum

**Key Points**

- Because the Strategic Resource functions as the portfolio's Drum, prioritization rules are especially consequential when applied to competing demands on that specific resource: an incorrect or inconsistent prioritization decision at this point can cascade into schedule disruption for every project depending on the Strategic Resource's calendar, not merely the two or three projects directly competing in the moment.
- When a Red-zone project's need for the Strategic Resource conflicts with an already-scheduled commitment to a Green-zone project, the prioritization rules typically favor reordering the Strategic Resource's near-term calendar to serve the Red-zone project first — but this reordering decision should be made deliberately, with visibility into how it affects the displaced project's own buffer status, rather than applied automatically without considering second-order effects.
- [Unverified] The specific mechanics of how far a prioritization-driven reordering of the Strategic Resource's calendar is permitted to disrupt already-committed downstream schedule slots likely varies by organizational risk tolerance and is not standardized in core CCPM methodology, though practitioner sources generally agree the reordering decision itself should be visible and deliberate rather than informal.

### Comparison: Ad Hoc versus Rule-Based Cross-Project Prioritization

| Aspect | Ad Hoc Prioritization | Rule-Based (Buffer-Status) Prioritization |
| --- | --- | --- |
| Basis for decision | Advocacy strength, seniority, calendar due date | Objective buffer status (zone and relative penetration) |
| Consistency across instances | Variable, dependent on who is negotiating | Consistent, repeatable given the same underlying data |
| Transparency to project managers | Often opaque or perceived as political | Transparent — same dashboard used for monitoring and prioritization |
| Risk of misallocating urgent attention | High — urgency claims may not reflect actual risk | Lower — buffer status directly reflects actual schedule risk |
| Effect on Strategic Resource Drum stability | Prone to disruptive, inconsistent reordering | Reordering occurs deliberately, guided by consistent criteria |
| Organizational trust in the process | Can erode if perceived as favoritism-driven | Generally higher, given transparent and consistent criteria |

### Common Pitfalls in Applying Prioritization Rules

- **Allowing frequent strategic-priority overrides.** Treating the formal override mechanism as a routine escape valve, rather than a rare, deliberately authorized exception, undermines confidence in buffer-status-based prioritization and can reintroduce the political dynamics the rules were designed to eliminate.
- **Prioritizing by calendar due date when buffer status conflicts with it.** A project with a nearer calendar due date but comfortably Green buffer status does not warrant priority over a Red-zone project with a later due date — reverting to due-date-based prioritization discards the statistical basis the buffer-status approach provides.
- **Failing to consider second-order effects when reordering the Strategic Resource's calendar.** Prioritizing one project's urgent need without visibility into how the resulting schedule disruption affects other, previously-scheduled projects can convert one project's Red-zone recovery into a new Red-zone risk for a different project.
- **Applying prioritization rules inconsistently across review cycles.** If different portfolio reviewers apply the buffer-status criteria differently, or apply secondary rules unpredictably, the intended consistency benefit of rule-based prioritization is undermined even though the underlying data remains objective.

**Conclusion**

Prioritization rules across concurrent projects replace informal, advocacy-driven resource contention resolution with an objective, buffer-status-based decision framework, ensuring that when multiple projects compete for shared attention or Strategic Resource capacity, the project facing genuinely the greatest schedule risk is served first. By anchoring prioritization to the same buffer-status data already used for routine project health monitoring, and by reserving strategic-priority overrides for rare, deliberately authorized exceptions, multi-project CCPM maintains both the transparency and the coordination discipline needed to protect the entire portfolio's committed delivery performance.

**Related Topics**

- Buffer Management Across a Project Portfolio
- The Strategic Resource as a Cross-Project Drum
- Fever Charts for Monitoring Project Health
- Staggering Project Starts to Protect the Drum Resource
- Resource Contention and Multitasking Problems
- Buffer Management and Buffer Status Zones (Red/Yellow/Green)
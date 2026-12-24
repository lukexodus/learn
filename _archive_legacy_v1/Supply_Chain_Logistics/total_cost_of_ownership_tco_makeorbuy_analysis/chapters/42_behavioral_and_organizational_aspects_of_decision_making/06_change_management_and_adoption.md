## Change Management and Adoption


### Overview

Change Management and Adoption addresses the structured discipline of guiding people and organizations through the transition following a Make-or-Buy decision, ensuring that the modeled Total Cost of Ownership (TCO) benefits are actually realized in practice rather than eroded by implementation friction, workforce resistance, or incomplete adoption of new processes and systems. Where Building Consensus and Executive Sponsorship addresses securing agreement and backing before and during a decision, this topic addresses the sustained operational work of executing the transition itself.

### Core Concepts

**Change Management**

A structured approach to transitioning individuals, teams, and organizations from a current state to a desired future state, encompassing the people-side activities (communication, training, support) that accompany a process, technology, or organizational change.

**Adoption**

The degree to which affected individuals actually use a new system, process, or way of working as intended, distinct from mere technical deployment — a system can be fully deployed while remaining substantially unadopted if users continue relying on prior workarounds or informal processes.

**Realized vs. Modeled Benefit Gap**

The difference between the TCO or benefit projections used to justify a Make-or-Buy decision and the actual outcomes achieved during and after implementation — change management failures are a common driver of this gap, since much of a Make-or-Buy decision's projected benefit depends on people actually working in the new way the decision assumed.

### Standard Change Management Frameworks

**Kotter's 8-Step Change Model**

- A sequential framework: (1) create urgency, (2) build a guiding coalition, (3) form a strategic vision, (4) enlist volunteer support, (5) enable action by removing barriers, (6) generate short-term wins, (7) sustain acceleration, (8) institute change into organizational culture. Widely used as a high-level structuring framework for major transitions.

**ADKAR Model (Prosci)**

- An individual-level change model focused on the sequence of outcomes each affected person must move through: Awareness (of the need for change), Desire (to support and participate), Knowledge (of how to change), Ability (to implement new skills and behaviors), Reinforcement (to sustain the change). Particularly useful for diagnosing *why* adoption is stalling at an individual or team level, since a barrier at one stage (e.g., lack of Desire) requires a different intervention than a barrier at another (e.g., lack of Ability).

**Lewin's Change Model (Unfreeze-Change-Refreeze)**

- A simpler three-stage conceptual model: unfreezing existing norms and practices, implementing the change, and refreezing new norms into standard practice — useful primarily as a conceptual framing for why change requires deliberate effort at both the transition and the stabilization stages, rather than assuming a new state will persist automatically once implemented.

### Change Management Activities Across the Implementation Lifecycle

```mermaid
flowchart TD
    A[Decision Finalized] --> B[Develop Change Management Plan]
    B --> C[Communication: Build Awareness and Desire]
    C --> D[Training: Build Knowledge and Ability]
    D --> E[Go-Live / Transition Execution]
    E --> F[Monitor Adoption Metrics]
    F --> G{Adoption Meeting Targets?}
    G -->|No| H[Diagnose Barrier: ADKAR Stage]
    H --> I[Targeted Intervention]
    I --> F
    G -->|Yes| J[Reinforcement: Sustain New Practice]
    J --> K[Realized Benefit Tracking Against TCO Model]
```

### Common Adoption Barriers in Make-or-Buy Transitions

- **Workflow disruption**: even a superior new system or vendor arrangement requires affected staff to change established habits and workflows, which carries a real productivity cost during the transition period — a cost that should ideally be anticipated and quantified in the original TCO model's implementation cost estimate rather than treated as an unexpected overrun.
- **Skill gaps**: a Buy decision moving to a new vendor platform, or a Make decision requiring new in-house capabilities, both may require training investment not fully captured in the original analysis if change management planning was not integrated into the Make-or-Buy evaluation from the outset.
- **Loss aversion and workflow attachment**: staff who have developed expertise and efficiency in an existing system or process may experience the transition as a genuine loss of accumulated capability, independent of the objective merits of the new arrangement — connecting to, but distinct from, the sunk cost and status quo dynamics discussed in Cognitive Biases in Cost and Sourcing Decisions, since this concerns individual skill investment rather than organizational financial investment.
- **Incomplete communication of rationale**: staff who do not understand why a change was made, or who were not meaningfully engaged during the decision process (see Stakeholder Analysis and Engagement), are more likely to experience the change as arbitrary or imposed, reducing willing adoption.

### Measuring Adoption and Realized Benefit

Change management effectiveness is typically tracked through a combination of:

- **Usage metrics**: actual utilization rates of a new system or process relative to target or expected levels.
- **Process compliance metrics**: the degree to which affected staff follow the new intended process versus reverting to legacy workarounds.
- **Benefit realization tracking**: comparing actual post-implementation costs and outcomes against the original TCO model's projections, explicitly attributing any gap to specific causes (e.g., slower-than-planned adoption, unanticipated integration issues, or a genuinely flawed original estimate) rather than treating all deviation as undifferentiated "implementation risk."

$$Benefit_{realized} = Benefit_{modeled} \times Adoption_{rate} - Cost_{transition}$$

Where $Adoption_{rate}$ represents the degree to which the new system or process is actually used as intended (as a proportion of full target adoption), and $Cost_{transition}$ captures the direct costs of the change management effort itself (training, communication, temporary productivity loss). This relationship illustrates that even a Make-or-Buy decision with a strong theoretical TCO advantage can fail to deliver its projected benefit if adoption remains low, making change management effort an investment directly connected to benefit realization rather than a separate, optional add-on to implementation.

### Key Points

- **Change management should be planned and budgeted as part of the original Make-or-Buy analysis**, not treated as a downstream implementation detail — the transition and adoption cost captured in $Cost_{transition}$ above is a real component of Total Cost of Ownership that a narrow pre-decision analysis can understate if change management is not considered until after the decision is made.
- **The ADKAR model's staged diagnostic approach is particularly useful for troubleshooting stalled adoption**, since generic interventions (e.g., more communication) are ineffective if the actual barrier is at a different stage (e.g., staff have Awareness and Desire but lack the Ability due to insufficient training) — correctly diagnosing the stage at which adoption is stalling determines which intervention will actually help.
- **Loss aversion tied to accumulated skill and workflow familiarity is a genuine psychological cost of transition**, distinct from organizational-level sunk cost dynamics, and should be acknowledged and addressed through training and support rather than dismissed as mere resistance to change.
- Benefit realization tracking against the original TCO model closes the loop between the pre-decision analysis and actual outcomes, and should explicitly distinguish adoption shortfalls from estimation errors in the original model — conflating the two can lead an organization to either wrongly blame a sound analysis for an adoption failure, or wrongly continue trusting a flawed analysis because adoption happened to proceed smoothly.
- Reinforcement (the final ADKAR stage, and Lewin's "refreezing") is frequently under-resourced relative to earlier transition stages, despite being necessary to prevent reversion to legacy practices once initial implementation attention and support taper off.

### Example

A local government office that has migrated from an in-house document management system to a vendor platform, following a TCO analysis projecting significant efficiency gains, finds six months post-implementation that actual efficiency gains are well below projected levels. Applying the ADKAR diagnostic framework, the organization determines that staff have Awareness of the new system and Desire to use it, but lack sufficient Knowledge of certain advanced features that were expected to drive much of the projected efficiency gain — a gap traced to abbreviated initial training rather than to a flawed original TCO model. Targeted supplemental training addressing the specific Knowledge gap, combined with reinforcement mechanisms (updated process documentation, periodic refresher sessions) to sustain the new practice, closes much of the gap between modeled and realized benefit, illustrating the value of explicitly diagnosing the adoption barrier rather than either abandoning the new system or assuming the original analysis was simply wrong.

### Related Topics

- ADKAR Model and Individual-Level Change Diagnosis
- Kotter's 8-Step Change Model for Organizational Transitions
- Benefit Realization Tracking and Post-Implementation Review
- Stakeholder Analysis and Engagement
- Building Consensus and Executive Sponsorship
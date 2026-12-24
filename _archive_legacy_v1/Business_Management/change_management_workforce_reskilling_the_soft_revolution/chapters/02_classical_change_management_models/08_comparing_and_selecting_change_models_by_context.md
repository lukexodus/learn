## Comparing and Selecting Change Models by Context


### Overview

No single change management model is universally optimal; each classical model was built to answer a different underlying question — psychological experience, individual adoption barriers, organizational transition, systemic performance, or process iteration. Selecting the right model (or combination of models) for a given initiative depends on the change's **scale**, **nature**, **time horizon**, **primary risk**, and the **level at which intervention is needed** (individual, team, or organizational system). This item synthesizes the models covered under classical change management theory — Kotter's 8-Step Model, the ADKAR Model, Bridges' Transition Model, the Kübler-Ross Change Curve, the Satir Change Model, and Deming's PDCA Cycle — into a unified selection framework.

### Summary of Models and Their Core Lens

| Model | Core Question Answered | Unit of Analysis | Structure |
| --- | --- | --- | --- |
| Kotter's 8-Step Model | How does leadership sequence organization-wide change? | Organization / leadership process | Eight sequential steps |
| ADKAR (Prosci) | What individual barrier is blocking adoption, and what intervention fixes it? | Individual | Five gated, ordered elements |
| Bridges' Transition Model | What psychological transition must people go through, especially the ambiguous middle? | Individual / group psychology | Three overlapping phases |
| Kübler-Ross Change Curve | What emotional stage is a person in, and how should a manager respond? | Individual emotional state | Five (or six) largely sequential emotional stages |
| Satir Change Model | How does system performance evolve through disruption and reintegration? | Team / system performance | Five sequential stages with a performance curve |
| Deming's PDCA Cycle | How do we test, validate, and iteratively scale a specific change? | Process / intervention | Continuous four-stage loop |

### Selection Criteria

**By primary risk or symptom observed**

| Symptom in the Organization | Most Relevant Model(s) | Why |
| --- | --- | --- |
| Leadership lacks a coordinated rollout plan | Kotter's 8-Step Model | Structures organization-wide sequencing, coalition-building, and momentum |
| Adoption is inconsistent across individuals/teams, unclear why | ADKAR | Diagnostic scoring pinpoints the specific barrier (Awareness, Desire, Knowledge, Ability, Reinforcement) per person or group |
| People express confusion, anxiety, or ambiguity mid-rollout | Bridges' Transition Model | Explicitly designed to manage the "in-between," ambiguous Neutral Zone |
| Employees show visible emotional resistance (anger, denial, disengagement) | Kübler-Ross Change Curve | Helps managers interpret and respond to emotional reactions appropriately |
| Team performance/productivity dips sharply after a disruptive announcement | Satir Change Model | Frames the dip as an expected, temporary stage (Chaos) preceding a new, often higher, baseline |
| The change itself is untested or high-uncertainty (new process, new tool) | Deming's PDCA Cycle | Structures small-scale piloting and iterative refinement before full rollout |

**By scale and time horizon**

- **Enterprise-wide, multi-year transformation** (e.g., ERP migration, M&A integration): Kotter's 8-Step Model typically provides the top-level sequencing; ADKAR is layered underneath to manage individual adoption at each step.
- **Team-level process change** (e.g., new engineering workflow): Satir Change Model or Deming's PDCA Cycle are often more appropriate given their focus on performance trajectories and iterative testing at a smaller scale.
- **Individual role or behavior change** (e.g., adopting a new tool, new reporting relationship): ADKAR and Bridges' Transition Model both operate effectively at this granularity; ADKAR for structured diagnosis, Bridges' for managing the emotional "middle."
- **Emotionally significant change** (layoffs, restructuring, loss of team identity): Kübler-Ross Change Curve and Bridges' Transition Model are most directly applicable given their grounding in psychological/emotional process.

```mermaid
flowchart TD
    Start["What is the primary (svg_diagram)<br/>change management need?"] --> Q1{"Organization-wide<br/>sequencing needed?"}
    Q1 -->|Yes| Kotter["Kotter's 8-Step Model"]
    Q1 -->|No| Q2{"Need to diagnose<br/>individual barriers?"}
    Q2 -->|Yes| ADKAR["ADKAR"]
    Q2 -->|No| Q3{"Ambiguous,<br/>in-between period<br/>is the main issue?"}
    Q3 -->|Yes| Bridges["Bridges' Transition Model"]
    Q3 -->|No| Q4{"Strong emotional<br/>reactions present?"}
    Q4 -->|Yes| KR["Kübler-Ross Change Curve"]
    Q4 -->|No| Q5{"Team/system<br/>performance trajectory<br/>is the concern?"}
    Q5 -->|Yes| Satir["Satir Change Model"]
    Q5 -->|No| Q6{"Change is untested,<br/>needs piloting?"}
    Q6 -->|Yes| PDCA["Deming's PDCA Cycle"]
    Q6 -->|No| Combine["Combine multiple models"]
```

### Combining Models: A Layered Approach

**Key Points**

- Classical models are frequently **layered rather than used in isolation**, since they operate at different levels of analysis (organizational sequencing vs. individual diagnosis vs. emotional process vs. iterative testing).
- A common enterprise pattern: use **Kotter** for the overall organizational sequence and sponsor coalition; use **ADKAR** to assess and coach individuals or teams within each Kotter step; use **Bridges'** or **Kübler-Ross** framing to help managers interpret resistance behavior observed during ADKAR assessments; use **PDCA** to structure how specific interventions (training formats, communication approaches) are piloted and refined before being scaled organization-wide.
- No model substitutes for the others' blind spots: ADKAR does not explain *why* someone feels resistant (Bridges'/Kübler-Ross fill this gap); Kotter does not diagnose individual adoption barriers (ADKAR fills this gap); none of the psychological models provide a data-driven testing loop (PDCA fills this gap).

### Example: Layered Model Selection for an ERP Migration

A 5,000-employee company is migrating from a legacy ERP system to a cloud-based platform over 18 months.

1. **Organizational sequencing (Kotter)**: Leadership establishes urgency around legacy system end-of-life risk, builds a cross-functional guiding coalition, and defines a phased rollout by business unit.
2. **Piloting the rollout mechanics (PDCA)**: Before full deployment, the project team pilots the migration and training approach with a single finance sub-team, measuring error rates and support ticket volume, then iterates on the training materials based on pilot results.
3. **Individual diagnosis during rollout (ADKAR)**: As each business unit goes live, change practitioners survey ADKAR scores to identify whether low adoption in a given unit stems from Awareness, Desire, Knowledge, or Ability gaps, and target interventions accordingly.
4. **Managing the ambiguous cutover period (Bridges')**: During the weeks where the old system is being decommissioned but the new system is not fully trusted, leadership applies Bridges' Neutral Zone guidance — frequent communication, temporary support structures, and short-term wins — to sustain morale.
5. **Interpreting resistance behavior (Kübler-Ross)**: Managers use the Change Curve to distinguish between employees in Denial (who need clearer factual communication) versus Anger (who need to be heard) versus Bargaining (who need clear boundaries on what is and is not negotiable in the new process).

### Common Pitfalls in Model Selection

- **Using ADKAR alone for organization-wide sequencing**: ADKAR diagnoses individuals effectively but does not itself provide guidance on organizational-level sequencing, coalition-building, or momentum — pairing with Kotter or a similar structural framework addresses this gap.
- **Treating emotional models (Kübler-Ross, Bridges') as sufficient project management**: These models explain and help manage the human experience of change but do not provide project milestones, success metrics, or a testing methodology — PDCA or a formal project management framework is needed alongside them.
- **Applying PDCA to highly emotional, one-time change events**: Piloting a layoff or reorganization on a "small group first" basis, the way one might pilot a software rollout, is generally inappropriate and can damage trust; PDCA is best suited to testable, iterative process changes rather than singular, high-stakes emotional events.
- **Assuming one model must be chosen exclusively**: Organizations sometimes debate "ADKAR vs. Kotter" as though they are competitors, when in practice they answer different questions and are commonly used together.

**Related Topics**

- The ADKAR Model and the Prosci Methodology
- Bridges' Transition Model and the Neutral Zone
- The Kübler-Ross Change Curve in Organizational Contexts
- The Satir Change Model
- Deming's Plan-Do-Check-Act Cycle Applied to Change
- Kotter's 8-Step Change Model
- Designing a multi-model change management playbook
- Change readiness and organizational diagnostic assessments
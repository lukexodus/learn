## The ADKAR Model and the Prosci Methodology

### Overview

ADKAR is an outcome-oriented change management model developed by Prosci, a research organization founded by Jeff Hiatt in the mid-1990s after studying more than 900 organizations undergoing change. The model's name is an acronym describing five sequential milestones an individual must achieve for a change to succeed: Awareness, Desire, Knowledge, Ability, and Reinforcement. Unlike organizational-level frameworks that focus on process redesign or project milestones, ADKAR is explicitly individual-focused: Prosci's research holds that organizational change only succeeds when the individuals within it change, one person at a time.

The Prosci Methodology is the broader change management system built around ADKAR. It combines three complementary elements: the ADKAR Model (individual change), the Prosci 3-Phase Process (project-level change management activities), and the PCT (People, Change, Transition) Model (organizational alignment). ADKAR functions as both a diagnostic tool (identifying where individuals are stuck) and a coaching framework (guiding what intervention to apply at each stage).

### The Five ADKAR Elements

**Awareness** — of the need for change. This is understanding *why* the change is happening, including the business drivers, risks of not changing, and context. Awareness is built primarily through communication from senior leaders and sponsors, since employees tend to trust the "why" more when it comes from leadership rather than the project team.

**Desire** — to participate in and support the change. This is personal motivation, and it is the hardest element to influence because it depends on individual circumstances ("what's in it for me"), organizational history with past changes, and the nature of the change itself. Desire is heavily influenced by manager and supervisor engagement, not just top-down messaging.

**Knowledge** — of how to change. This covers the information, training, and understanding needed to know what to do during and after the transition — new skills, processes, tools, and behaviors.

**Ability** — to implement required skills and behaviors. Knowledge alone does not guarantee performance; Ability is the demonstrated capability to actually execute the new way of working, often requiring practice, coaching, and time.

**Reinforcement** — to sustain the change. This includes mechanisms that make the change "stick": recognition, rewards, corrective feedback, and celebrating milestones, preventing regression to old behaviors.

### Sequential and Barrier-Based Logic

A defining characteristic of ADKAR is that the elements build sequentially — a person cannot skip a stage. If Desire is absent, additional training (Knowledge) will not help, because the person is not yet motivated to use it. This makes ADKAR a **barrier diagnostic**: change practitioners assess where an individual or group is "stuck" and apply targeted interventions for that specific gap rather than a generic, one-size-fits-all communication push.

```mermaid
flowchart LR
    A["Awareness (svg_diagram)<br/>Why change is needed"] --> D["Desire<br/>Motivation to engage"]
    D --> K["Knowledge<br/>How to change"]
    K --> AB["Ability<br/>Demonstrated skill"]
    AB --> R["Reinforcement<br/>Sustaining the change"]

    style A fill:#dbeafe,stroke:#1e3a8a
    style D fill:#fee2e2,stroke:#7f1d1d
    style K fill:#dcfce7,stroke:#14532d
    style AB fill:#fef9c3,stroke:#713f12
    style R fill:#f3e8ff,stroke:#581c87
```

### ADKAR Scoring and Assessment

Prosci practitioners typically score each individual or group on a 1–5 scale per element, where a score of 3 or higher generally indicates the milestone has been achieved and a lower score indicates a barrier point. The lowest scored element becomes the priority for intervention, since deficits downstream of it usually cannot be resolved until the lower barrier is cleared.

**Example**

A finance team migrating to a new ERP system is surveyed mid-rollout:

| Element | Avg. Score (1–5) | Interpretation |
| --- | --- | --- |
| Awareness | 4.2 | Team understands why the ERP change is happening |
| Desire | 2.1 | Low motivation — barrier point |
| Knowledge | 3.5 | Some training has occurred |
| Ability | 1.8 | Cannot yet perform tasks (blocked by Desire) |
| Reinforcement | N/A | Not yet applicable |

Because Desire is the lowest score and precedes Knowledge/Ability in the sequence, the intervention plan targets Desire first — for example, addressing specific resistance points raised by frontline managers — rather than scheduling additional training, which would not resolve a motivation gap.

### The Prosci 3-Phase Process

While ADKAR diagnoses individual change, the Prosci 3-Phase Process structures the project-level activities that produce ADKAR outcomes across a population:

1. **Phase 1 — Prepare Approach**: Define the change strategy, assess change characteristics and organizational attributes, and build the core change management team and sponsor coalition.
2. **Phase 2 — Manage Change**: Develop and execute the individual change management plans — communications, sponsorship, coaching, training, and resistance management plans — each mapped explicitly to one or more ADKAR elements.
3. **Phase 3 — Sustain Outcomes**: Assess adoption and usage, diagnose gaps using ADKAR, identify root causes, and implement corrective actions and reinforcement mechanisms.

```mermaid
flowchart TD
    subgraph P1["Phase 1: Prepare Approach (svg_diagram)"]
        A1[Define strategy] --> A2[Assess change & org]
        A2 --> A3[Assemble sponsor coalition]
    end
    subgraph P2["Phase 2: Manage Change"]
        B1[Communications plan] --> B2[Sponsor roadmap]
        B2 --> B3[Coaching plan]
        B3 --> B4[Training plan]
        B4 --> B5[Resistance management plan]
    end
    subgraph P3["Phase 3: Sustain Outcomes"]
        C1[Measure adoption] --> C2[Diagnose ADKAR gaps]
        C2 --> C3[Corrective action & reinforcement]
    end
    P1 --> P2 --> P3
```

### Mapping Interventions to ADKAR Barriers

| ADKAR Gap | Typical Root Cause | Common Intervention |
| --- | --- | --- |
| Low Awareness | Insufficient or unclear communication from credible sources | Leadership-led messaging, town halls, FAQs |
| Low Desire | Fear of job loss, past change fatigue, lack of personal benefit | Manager one-on-ones, addressing "what's in it for me," resistance management |
| Low Knowledge | Inadequate or poorly timed training | Formal training, job aids, documentation |
| Low Ability | Training was theoretical, not practiced | Coaching, simulations, hands-on practice, hypercare support |
| Low Reinforcement | No recognition or accountability mechanisms post go-live | Performance metrics tied to new behavior, celebration of milestones, corrective coaching |

### The PCT (People, Change, Transition) Model

Prosci's PCT Model is used to diagnose whether an organizational change effort is underperforming due to a poorly designed solution, an ineffective change management approach, or a poorly managed project. It cross-references three dimensions — the **People** side (ADKAR), the **Change** side (solution design), and the **Transition** side (project management) — to identify which dimension is the root cause of underperformance, since practitioners often default to blaming "resistance" when the actual failure lies in project execution or solution design.

### Relationship to Kotter's 8-Step Model

[Inference] Because Kotter's 8-Step Model operates primarily at the organizational and leadership-process level (e.g., "Create a Guiding Coalition," "Generate Short-Term Wins") while ADKAR operates at the individual level, many practitioners treat the two as complementary rather than competing: Kotter's steps describe *what the organization does*, and ADKAR describes *the psychological sequence each affected individual must go through* as a result. Organizations sometimes layer ADKAR milestones underneath each Kotter step as a way to verify that leadership actions are actually producing individual-level movement.

### Common Pitfalls

- **Treating ADKAR as linear-only for communications**: teams sometimes blast Awareness-level messaging repeatedly even after Awareness is already high, when the real gap is Desire.
- **Skipping the assessment step**: applying generic training to everyone regardless of individual ADKAR scores wastes resources on people who are already at Ability.
- **Under-resourcing Reinforcement**: many change initiatives declare success at go-live and disband the change team, causing reversion to old behaviors within weeks.
- **Sponsor absence**: Prosci's research consistently identifies active and visible executive sponsorship as the single largest correlator with change success, and its absence is a frequent root cause of low Desire scores. [Unverified: specific correlation figures vary by Prosci benchmarking report edition and should be checked against the current Best Practices in Change Management report.]

### Certification and Tooling

Prosci offers formal certification programs (e.g., "Change Management Certification") and licensable tools including the ADKAR Dashboard, Prosci Sponsor Assessment, and Change Triage tools used to operationalize scoring and intervention planning at scale. [Unverified: specific product names, pricing, and certification curricula change over time and should be verified against Prosci's current published offerings.]

**Related Topics**

- Kotter's 8-Step Change Model
- Lewin's Change Management Model (Unfreeze–Change–Refreeze)
- McKinsey 7-S Framework
- Bridges' Transition Model
- Kübler-Ross Change Curve applied to organizational change
- Stakeholder resistance management techniques
- Change readiness assessments
- Sponsor coalition building and executive engagement strategies
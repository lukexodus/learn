## The Kübler-Ross Change Curve in Organizational Contexts

### Overview

The Kübler-Ross Change Curve, sometimes called the "Change Curve" or "Grief Curve" in organizational settings, is an adaptation of psychiatrist Elisabeth Kübler-Ross's five-stage model of grief, originally published in her 1969 book *On Death and Dying* to describe how terminally ill patients process their own mortality. The original stages — Denial, Anger, Bargaining, Depression, and Acceptance (often abbreviated DABDA) — were later adapted by management consultants and organizational psychologists as a metaphor for how employees emotionally process significant workplace change (layoffs, restructuring, mergers, system replacements, leadership changes).

It is important to note that Kübler-Ross herself did not design the model for organizational change; the business-context application is a later extrapolation by change management practitioners, not a direct extension of her clinical research. This origin matters for interpreting the model's limitations, covered below.

### The Five (or Six) Stages, Adapted for Change

| Stage | Grief Context (Original) | Organizational Change Context |
| --- | --- | --- |
| Denial | Refusing to believe a terminal diagnosis | Employees dismiss the change as temporary, a rumor, or something that "won't actually happen to my team" |
| Anger | Frustration and blame directed outward | Resentment toward leadership, the project team, or "the people who decided this"; complaints, venting |
| Bargaining | Attempting to negotiate more time or a different outcome | Employees propose compromises, exceptions for their team, or delays; attempts to preserve old processes in modified form |
| Depression | Sadness and hopelessness as reality sets in | Disengagement, lowered morale, reduced productivity, a sense of loss of competence or identity |
| Acceptance | Coming to terms with the situation | Employees begin engaging constructively with the new reality and exploring how to work within it |

Some organizational adaptations insert a sixth stage, **Exploration** or **Integration**, between Acceptance and full productivity, representing the period where employees experiment with new behaviors before they become habitual.

```mermaid
flowchart LR
    subgraph Curve["Emotional Response Over Time (svg_diagram)"]
        direction LR
        D["Denial"] --> A["Anger"]
        A --> B["Bargaining"]
        B --> Dep["Depression<br/>(low point)"]
        Dep --> Ac["Acceptance"]
        Ac --> E["Exploration /<br/>Integration"]
    end

    style D fill:#e0e7ff,stroke:#312e81
    style A fill:#fee2e2,stroke:#7f1d1d
    style B fill:#fef3c7,stroke:#78350f
    style Dep fill:#fecaca,stroke:#7f1d1d
    style Ac fill:#dcfce7,stroke:#14532d
    style E fill:#cffafe,stroke:#164e63
```

### The Morale/Productivity Dip Visualization

In most organizational renderings, the Change Curve is plotted with time on the horizontal axis and morale or productivity on the vertical axis, forming a "J-curve" or "U-curve" shape: performance and morale dip as employees move through Denial, Anger, Bargaining, and Depression, bottoming out around Depression, before recovering through Acceptance and Exploration.

This can be expressed conceptually as morale $M(t)$ declining from an initial baseline $M_0$ to a trough $M_{min}$ before recovering:

$$M(t) = M_0 - \Delta \cdot e^{-\lambda t}\sin(\omega t + \phi)$$

[Speculation] This equation is illustrative only — Kübler-Ross's original model, and its organizational adaptations, are qualitative and stage-based rather than derived from an underlying mathematical function; no standard, validated formula exists for morale over time in change management literature, and practitioners should treat the curve shape as a conceptual heuristic rather than a measurable trajectory.

### Practical Use in Change Management

**Key Points**

- The Change Curve is primarily used as a **communication and empathy tool** for managers and change leaders, helping them recognize that resistance (Anger, Bargaining) is often a normal emotional stage rather than intentional obstruction.
- It is commonly used in change management training to help middle managers interpret team behavior during a rollout and select an appropriate response (e.g., listening and validating during Anger, rather than pushing more information, which is more effective during Denial).
- Unlike ADKAR, the Change Curve is descriptive of emotional experience rather than prescriptive of discrete interventions — it explains *what an employee may be feeling* rather than providing a structured diagnostic score.

### Example

A manufacturing company announces that a plant will transition to a new automated production line over the next quarter, reducing manual assembly roles.

- **Denial**: Line workers assume the automation timeline will slip, as similar past announcements did not materialize.
- **Anger**: Once installation begins, workers express frustration in team meetings, directed at plant management and corporate leadership.
- **Bargaining**: Team leads propose a hybrid staffing model to preserve some manual roles, or request a delayed rollout for their shift.
- **Depression**: As the line goes live and some roles are confirmed as redundant, affected employees show visible disengagement and reduced participation in retraining sessions.
- **Acceptance**: With reskilling support and clear communication about new technician roles, employees begin attending training sessions voluntarily.
- **Exploration**: Employees start proposing improvements to the new automated workflow, indicating psychological ownership of the new system.

A change management response tailored to this curve would focus early communication and factual clarity during Denial, empathetic listening (not more facts) during Anger, clear boundary-setting during Bargaining, support resources during Depression, and reinforcement/recognition during Acceptance and Exploration.

### Criticisms and Limitations

- **Non-linear in practice**: Real employees rarely move through the stages in strict sequence; people may skip stages, revisit earlier stages, or experience several simultaneously. [Unverified: the degree of non-linearity is documented anecdotally and in later psychological critique of the original grief model, but is not rigorously quantified for organizational change specifically.]
- **Origin mismatch**: Because the model was built to describe terminal illness and bereavement, critics argue its direct transposition onto workplace change (e.g., a software rollout) risks overstating the emotional severity of routine business changes.
- **Lack of empirical organizational validation**: Unlike ADKAR, which Prosci derived from longitudinal study of organizational change initiatives, the Change Curve's organizational application has not been subjected to comparable empirical benchmarking. [Unverified — no widely cited large-sample study validates stage timing or universality in workplace settings.]
- **Risk of pathologizing normal resistance**: Framing employee pushback purely as a "grief stage" can inadvertently dismiss legitimate, rational objections to a poorly designed change as merely an emotional phase to be waited out.

### Comparison with Other Classical Models

| Dimension | Kübler-Ross Change Curve | Bridges' Transition Model | ADKAR |
| --- | --- | --- | --- |
| Origin | Adapted from clinical grief psychology | Purpose-built organizational consulting model | Empirical research across organizations (Prosci) |
| Focus | Emotional stages during change | Psychological transition phases (Ending, Neutral Zone, New Beginning) | Sequential individual milestones |
| Best used for | Building manager empathy, anticipating emotional reactions | Managing the ambiguous "in-between" period | Diagnosing specific adoption barriers |
| Structure | Discrete emotional stages, often non-linear | Three overlapping phases | Five gated, ordered elements |

**Related Topics**

- Bridges' Transition Model and the Neutral Zone
- The ADKAR Model and the Prosci Methodology
- Resistance management and root-cause diagnosis
- Manager-as-change-agent coaching techniques
- Psychological safety during organizational change
- Employee morale measurement during transitions
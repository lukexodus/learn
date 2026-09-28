## The Satir Change Model

### Overview

The Satir Change Model is a five-stage framework describing how individuals and systems (families, teams, organizations) move through significant change over time. It originates from the work of Virginia Satir, a family therapist widely regarded as a pioneer of family systems therapy in the mid-20th century. Her observations of how families reorganize around disruptive events were later adapted by organizational development practitioners — notably popularized in change management and software/technology contexts through Steve and Kathleen Smith's writings — as a general model of how any human system processes change over time.

The model plots **performance** (or output, productivity, competence) against **time**, describing a characteristic dip-and-recovery pattern that is structurally similar in shape to the Kübler-Ross Change Curve but derived from systems-therapy observation rather than grief psychology, and framed around performance rather than emotional stages.

### The Five Stages

**Late Status Quo** — The stable, familiar state before change is introduced. Performance is steady and predictable, even if the status quo itself is suboptimal; the system has established norms, roles, and routines that everyone understands.

**Resistance** — Triggered by a **Foreign Element**: an external event, decision, or piece of information that disrupts the status quo (e.g., a merger announcement, a new tool mandate, a reorganization). The system's initial reaction is resistance — denial, minimizing, blaming, or rationalizing why the foreign element does not apply or will not work.

**Chaos** — Old ways of operating no longer function, but new ways are not yet established. This is the most volatile stage: performance drops sharply, people feel disoriented and incompetent, communication breaks down, and anxiety is high. Satir considered Chaos an unavoidable and even necessary stage — attempting to skip it typically means the change has not actually been internalized.

**Integration/Practice and New Status Quo (Transforming Idea)** — A **Transforming Idea** emerges: a new insight, skill, or practice that gives the system a way to make sense of the Foreign Element and reorganize around it. Performance begins climbing, often past the original baseline, as people practice and integrate the new approach — though early performance in this stage can be uneven, with false starts.

**New Status Quo** — The system stabilizes around the new norms, and performance levels off at a new (often higher) baseline than the original Late Status Quo, assuming the change was successfully integrated.

```mermaid
flowchart LR
    L["Late Status Quo (svg_diagram)"] -->|"Foreign Element introduced"| R["Resistance"]
    R --> C["Chaos<br/><i>Performance trough</i>"]
    C -->|"Transforming Idea"| I["Integration / Practice"]
    I --> N["New Status Quo<br/><i>New baseline</i>"]

    style L fill:#dbeafe,stroke:#1e3a8a
    style R fill:#fef3c7,stroke:#78350f
    style C fill:#fecaca,stroke:#7f1d1d
    style I fill:#fef9c3,stroke:#713f12
    style N fill:#dcfce7,stroke:#14532d
```

### Performance-Over-Time Shape

The distinguishing visual signature of the Satir model, relative to other classical models, is that performance in the New Status Quo can exceed the original Late Status Quo baseline — the model explicitly allows for the change to produce a net improvement, not merely a return to prior performance levels.

Conceptually, if $P_0$ is baseline performance in the Late Status Quo and $P_{trough}$ is the performance level during Chaos, the New Status Quo performance $P_{new}$ satisfies:

$$P_{trough} < P_0 \leq P_{new}$$

[Inference] This ordering ($P_{new}$ at or above $P_0$) reflects the model's general framing that successful integration of a Transforming Idea yields improved capability, but the actual magnitude of improvement — or whether improvement occurs at all — depends entirely on the quality of the Transforming Idea and how well it is integrated; the model does not guarantee $P_{new} > P_0$ in practice.

### Key Points

- **The Foreign Element is often outside the system's control**, but the *reaction* to it (Resistance) is a predictable, normal system response — not a sign of dysfunction or poor character among employees.
- **Chaos is functionally necessary**, not a failure state to be minimized at all costs; the Satir model treats it as the phase where old patterns are genuinely broken down, which must happen before new patterns can form.
- **The Transforming Idea is the pivot point** — without a genuinely new organizing principle (a skill, an insight, a reframe), a system in Chaos can stall indefinitely or regress rather than reaching Integration.
- **Performance dips are expected, not exceptional** — leaders using this model set stakeholder expectations that a temporary performance dip during Chaos is a normal part of successful change, not evidence the change is failing.

### Example

A software engineering organization moves from a monolithic release process to a continuous deployment (CI/CD) pipeline.

- **Late Status Quo**: Teams are comfortable with quarterly releases, manual QA sign-off, and a known (if slow) cadence.
- **Foreign Element**: Leadership mandates a shift to CI/CD with automated testing and weekly releases.
- **Resistance**: Engineers argue that automated tests cannot catch what manual QA catches, and that the team's codebase is "not ready" for this kind of pipeline.
- **Chaos**: Initial automated pipelines are unreliable, deployments break production more frequently, and team velocity metrics drop as engineers spend time debugging the pipeline rather than shipping features.
- **Transforming Idea**: The team adopts feature flags and canary deployments, giving them a way to deploy frequently while limiting blast radius — this reframes CI/CD from "riskier releases" to "safer, incremental releases."
- **New Status Quo**: Within a few months, deployment frequency is significantly higher, mean time to recovery from incidents drops, and the team reports higher confidence in shipping than under the old quarterly model.

### Comparison with Other Classical Models

| Dimension | Satir Change Model | Kübler-Ross Change Curve | Bridges' Transition Model | ADKAR |
| --- | --- | --- | --- | --- |
| Origin discipline | Family systems therapy | Grief psychology | Organizational consulting | Empirical change management research (Prosci) |
| Primary axis plotted | Performance/output over time | Morale/emotion over time | Not typically plotted quantitatively | Individual milestone scores |
| Key mechanism | Foreign Element → Chaos → Transforming Idea | Sequential emotional stages | Ending → Neutral Zone → New Beginning | Sequential, gated elements |
| Distinctive feature | Explicitly allows new baseline to exceed old baseline | Explains emotional reactions like Anger, Bargaining | Frames the "in-between" period as manageable, not just endured | Provides scoreable, diagnosable barriers |

### Common Pitfalls

- **Trying to prevent Chaos entirely**: Leaders sometimes over-engineer change plans to avoid any dip in performance, which the Satir model suggests may prevent the genuine reorganization needed for lasting change.
- **Introducing the Foreign Element without a plan for the Transforming Idea**: Announcing disruptive change without equipping teams with new skills, tools, or frameworks can leave a system stuck in Chaos indefinitely.
- **Misreading Resistance as the end state**: Similar to the Kübler-Ross Change Curve, Resistance is a normal early-stage reaction rather than a final verdict on the change's viability.
- **Underestimating the time Integration/Practice takes**: Early performance during Integration can be uneven, and declaring success too early — before the New Status Quo genuinely stabilizes — risks reverting to old patterns.

**Related Topics**

- The Kübler-Ross Change Curve in Organizational Contexts
- Bridges' Transition Model and the Neutral Zone
- The ADKAR Model and the Prosci Methodology
- Systems thinking in organizational development
- Psychological safety during periods of Chaos
- Designing and communicating a "Transforming Idea" for teams
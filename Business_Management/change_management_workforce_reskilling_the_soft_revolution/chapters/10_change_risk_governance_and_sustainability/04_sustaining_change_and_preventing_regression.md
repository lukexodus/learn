## Sustaining Change and Preventing Regression


### Overview

Sustaining change and preventing regression is the discipline of ensuring that new behaviors, skills, and processes remain embedded after a reskilling initiative's formal rollout ends, rather than allowing employees to revert to legacy practices once project-team attention, novelty, and structured support fade. This corresponds to the "Reinforcement" stage of the ADKAR model — the final and frequently under-resourced stage, where organizations that invest heavily in Awareness, Desire, Knowledge, and Ability often under-invest in the mechanisms required to make the new behavior durable.

### Key Points

- Regression to legacy behavior is a well-documented risk even after apparently successful initial adoption, since early adoption often reflects compliance during active monitoring rather than genuine habit formation.
- Sustainment requires deliberate mechanisms — it does not happen automatically once training is complete and go-live has occurred.
- Reinforcement operates at multiple levels simultaneously: individual habit formation, manager behavior, and organizational systems/incentives; addressing only one level typically leaves regression risk unmitigated at the others.
- Sustainment planning should be designed concurrently with the initial rollout, not treated as an afterthought once go-live metrics look satisfactory. [Inference — a standard practitioner recommendation, not a universally quantified claim]

### Why Regression Happens

- **Habit strength of legacy behavior**: employees may have performed the old process for years; new behaviors require repeated reinforcement to become similarly automatic, and under time pressure or stress, people tend to default to the most deeply ingrained behavior.
- **Withdrawal of structured support**: coaching, job aids, and champion availability often taper off after go-live, removing scaffolding before the new behavior is fully embedded.
- **Absence of reinforcing consequences**: if there is no visible difference in outcomes, recognition, or accountability between using the new process and reverting to the old one, there is limited incentive to sustain the change.
- **Manager modeling of old behavior**: if supervisors themselves have not fully adopted the new approach, or tacitly permit reversion under deadline pressure, teams take that as tacit permission to revert.
- **System/process gaps**: if legacy tools, shortcuts, or workarounds remain technically accessible after go-live, employees under pressure will often default to what is familiar and available.

```mermaid
flowchart TD
    A[Go-live: new behavior initially adopted] --> B{Reinforcement mechanisms present}
    B -->|No| C[Support tapers off]
    C --> D[No visible consequence for reverting]
    D --> E[Manager tacitly permits old behavior under pressure]
    E --> F[Legacy tools or workarounds still accessible]
    F --> G[Regression to legacy behavior]
    B -->|Yes| H[Coaching and job aids sustained]
    H --> I[Accountability and recognition tied to new behavior]
    I --> J[Manager consistently models new behavior]
    J --> K[Legacy access decommissioned]
    K --> L[New behavior becomes durable habit]
```

### Reinforcement Mechanisms by Level

#### Individual Level

- **Spaced repetition and refresher touchpoints**: short follow-up sessions at defined intervals (e.g., two weeks, six weeks, three months post-go-live) rather than a single training event.
- **Job aids and embedded performance support**: quick-reference materials or in-workflow prompts available at the point of need, reducing reliance on memory alone during high-pressure moments.
- **Proficiency assessment gates**: verifying actual competence (not just training attendance) before employees are considered fully transitioned, with additional coaching triggered for those who do not meet the threshold.

#### Manager Level

- **Manager accountability metrics**: incorporating adoption or proficiency indicators into supervisor performance conversations, since manager behavior strongly shapes team-level reinforcement.
- **Manager coaching and modeling**: ensuring supervisors are themselves fully proficient and visibly use the new process, not just nominally endorse it.
- **Manager-led recognition**: supervisors actively acknowledging employees who consistently apply the new behavior, reinforcing it socially within the team.

#### Organizational/Systems Level

- **Decommissioning legacy access**: removing or restricting access to old systems, forms, or workarounds once the new process is fully rolled out, closing the path of least resistance back to old behavior.
- **Incentive and recognition alignment**: ensuring formal performance metrics, bonuses, or career pathways reward the new behavior rather than inadvertently still rewarding legacy-process efficiency.
- **Sustained governance ownership**: assigning explicit post-rollout ownership (often to a functional business owner rather than the project team, which typically disbands after go-live) so that sustainment does not lose an accountable owner once the formal project closes.

```mermaid
flowchart LR
    A[Sustainment Plan] --> B[Individual Level]
    A --> C[Manager Level]
    A --> D[Organizational Systems Level]
    B --> B1[Spaced refresher sessions]
    B --> B2[Embedded job aids]
    B --> B3[Proficiency assessment gates]
    C --> C1[Manager accountability metrics]
    C --> C2[Manager coaching and modeling]
    C --> C3[Manager-led recognition]
    D --> D1[Decommission legacy access]
    D --> D2[Incentive alignment]
    D --> D3[Post-rollout ownership assigned]
```

### Measuring Sustainment

Sustainment metrics differ from initial adoption metrics in that they must be tracked over an extended period after go-live, not just at the point of go-live itself.

| Metric Type | Example | What It Reveals |
| --- | --- | --- |
| Usage/adoption trend over time | % of transactions using new process, tracked monthly for 6–12 months post-go-live | Whether adoption is stable, growing, or eroding |
| Proficiency trend | Error rates or task completion time, tracked over time | Whether skill application is improving or plateauing/declining |
| Legacy system access logs | Frequency of access to decommissioned or parallel legacy tools | Direct evidence of reversion behavior |
| Manager-reported team confidence | Periodic structured check-ins | Early qualitative signal before quantitative metrics decline |
| Attrition/retention in affected roles | Turnover rate compared to pre-change baseline | Whether the change is producing unintended workforce instability |

A declining usage or proficiency trend several months after go-live, even if initial adoption metrics looked strong, is a key early warning signal that reinforcement mechanisms may be insufficient. [Inference — general sustainment-monitoring guidance; specific thresholds vary by organization and initiative]

### Worked Example

A logistics company reskilling warehouse staff onto a new inventory management system observes strong adoption metrics in the first month post-go-live (92% of transactions processed through the new system) but does not establish ongoing monitoring beyond that initial window. Three months later, an unrelated audit reveals that legacy spreadsheet-based tracking — never formally decommissioned — has crept back into use on the night shift, now accounting for roughly 30% of inventory adjustments, introducing data discrepancies between shifts. [Inference — illustrative scenario for teaching purposes]

Root-cause review finds three reinforcement gaps: night-shift supervisors, who had less initial exposure to training, were less confident in the new system and tacitly permitted spreadsheet use under time pressure; the legacy spreadsheet template remained accessible on the shared drive; and no post-go-live metrics were tracked beyond the first 30 days, so the regression went undetected for months. Remediation combines targeted coaching for night-shift supervisors specifically, formal decommissioning of the legacy spreadsheet template, and establishment of a rolling 12-month adoption dashboard with an assigned business owner — addressing the individual, manager, and systems levels simultaneously rather than any single fix in isolation.

### Common Pitfalls

- **Treating go-live as the finish line**: project teams frequently disband or shift focus immediately after go-live, precisely when reinforcement becomes most critical.
- **Monitoring adoption only in the first 30–60 days**: early metrics reflect compliance during active oversight; sustained monitoring over 6–12 months is needed to detect genuine regression trends.
- **No accountable owner post-project**: sustainment requires an assigned owner (typically a business/operational leader) distinct from the disbanding project team.
- **Leaving legacy systems or workarounds accessible**: failing to decommission old paths of least resistance undermines even well-designed reinforcement efforts.
- **Addressing only one reinforcement level**: individual-level job aids alone cannot compensate for a manager who tacitly models legacy behavior, and manager accountability alone cannot compensate for systems that make reversion easy.
- **No connection to incentive structures**: if formal performance metrics still implicitly reward legacy-process efficiency, employees receive a mixed signal that undermines sustained behavior change.

**Related Topics**

- Diagnosing Sources and Root Causes of Resistance
- Resistance Management Strategies and Interventions
- Change Saturation and Portfolio-Level Risk Management
- Governance Bodies and Decision Rights for Change Programs
- Measuring Change Adoption and Proficiency
- ADKAR Model for Individual Change
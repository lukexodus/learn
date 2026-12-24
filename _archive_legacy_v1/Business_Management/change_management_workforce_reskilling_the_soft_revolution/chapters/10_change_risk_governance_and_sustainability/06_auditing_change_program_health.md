## Auditing Change Program Health

### Overview

Auditing change program health is the periodic, structured assessment of whether a change initiative is on track across its full breadth of success dimensions — not only schedule and budget, but stakeholder sentiment, adoption depth, risk posture, and governance functioning. Unlike routine status reporting, which typically tracks planned-versus-actual progress against a project plan, a health audit is a deliberate diagnostic exercise designed to surface problems that standard status reports often miss, particularly human and behavioral risks that do not show up in a Gantt chart.

### Key Points

- Health audits assess multiple dimensions simultaneously — schedule/budget, adoption, sentiment, risk, and governance — because strong performance on one dimension (e.g., on-time delivery) can mask serious weakness on another (e.g., adoption metrics that look positive only because of compliance monitoring, not genuine behavior change).
- Audits should be conducted at defined intervals or phase gates, not only when a problem has already become visible, since the purpose of auditing is early detection.
- A credible health audit typically combines quantitative metrics (adoption rates, training completion, risk scores) with qualitative input (stakeholder interviews, pulse survey open-text responses), since quantitative metrics alone can present a misleadingly positive picture, particularly around silent resistance.
- Audit findings should feed directly into governance decision-making, not exist as a standalone report with no defined consumer or action pathway.

### Dimensions of Change Program Health

#### 1. Schedule and Budget Health

Standard project management indicators: milestone adherence, budget variance, resource availability against plan.

#### 2. Adoption and Proficiency Health

Whether the target population is actually using the new process/tool/behavior, and whether they are doing so competently — distinct from training completion, which measures exposure rather than embedded capability. This connects directly to the sustainment metrics used in ongoing regression monitoring (usage trend, proficiency trend, legacy system access).

#### 3. Stakeholder Sentiment Health

Aggregate and segmented sentiment across the stakeholder population, distinguishing vocal sentiment (skeptics, blockers) from passive sentiment (silent resisters), since audits relying solely on visible feedback channels systematically under-detect the latter.

#### 4. Risk and Issue Health

Whether the risk register (see identifying and mitigating change-related risks) is being actively maintained, whether risk scores are trending up or down, and whether mitigation actions assigned to risk owners are actually being executed rather than merely documented.

#### 5. Governance Health

Whether governance bodies (steering committee, change governance board) are meeting as designed, making timely decisions within their defined authority, and whether escalations are being resolved within expected timeframes rather than stalling.

```mermaid
flowchart TD
    A[Change Program Health Audit] --> B[Schedule and Budget Health]
    A --> C[Adoption and Proficiency Health]
    A --> D[Stakeholder Sentiment Health]
    A --> E[Risk and Issue Health]
    A --> F[Governance Health]
    B --> G[Consolidated Health Assessment]
    C --> G
    D --> G
    E --> G
    F --> G
    G --> H{Overall status}
    H -->|Green| I[Continue as planned]
    H -->|Yellow| J[Targeted intervention on specific dimension]
    H -->|Red| K[Escalate to steering committee]
```

### Audit Methodology

#### Data Collection Sources

| Source | Dimension(s) Informed | Notes |
| --- | --- | --- |
| Project plan and budget tracking | Schedule/Budget | Standard PM reporting |
| System usage/telemetry data | Adoption and Proficiency | Objective, but requires interpretation (usage volume alone does not confirm correct usage) |
| Pulse surveys (closed and open-text) | Sentiment | Segment results by stakeholder group, not just aggregate score |
| One-on-one or focus group interviews | Sentiment, root-cause context | Higher-fidelity qualitative signal, particularly for silent resistance |
| Risk register review | Risk and Issue | Check not just documentation but whether assigned mitigations are actually executed |
| Governance meeting minutes/attendance | Governance | Verify decisions are being made and escalations resolved, not just that meetings occur |
| Manager check-ins | Sentiment, Adoption (frontline proxy) | Managers often detect issues before they surface in formal metrics |

#### Health Scoring Approach

A common approach assigns each dimension a status rating (e.g., Green/Yellow/Red) based on pre-defined threshold criteria, avoiding purely subjective judgment calls at audit time.

| Dimension | Green | Yellow | Red |
| --- | --- | --- | --- |
| Schedule/Budget | Within 5% variance | 5–15% variance | >15% variance or missed critical milestone |
| Adoption/Proficiency | Usage trend stable or improving, proficiency gate pass rate above target | Usage trend flat, some proficiency gaps | Usage trend declining or below adoption threshold |
| Sentiment | Majority positive/neutral across segments | Pockets of negative sentiment in specific segments | Widespread negative sentiment or high non-response rate suggesting disengagement |
| Risk | No open high-score risks without active mitigation | Some high-score risks with mitigation in progress | High-score risks unmitigated or trending upward |
| Governance | Decisions made within defined timeframes | Some escalations delayed | Escalations stalled, governance meetings not occurring as scheduled |

$$OverallHealth = \min(Dimension_1, Dimension_2, ..., Dimension_n)$$

Using the minimum (worst-scoring dimension) rather than an average for overall program status is a common practice, since averaging can mask a single critical weakness (e.g., strong schedule performance offsetting severe sentiment deterioration) that requires attention regardless of how other dimensions are performing. [Inference — this weighting approach is a widely used practitioner convention rather than a universally mandated standard; some organizations do use weighted averages instead]

### Worked Example

A hospital system running a mid-program health audit on its clinical documentation reskilling initiative (six months into a twelve-month rollout) finds the following:

- **Schedule/Budget**: Green — on schedule, within 3% of budget.
- **Adoption/Proficiency**: Yellow — system usage data shows 85% of documentation now occurs in the new format (appears strong), but proficiency assessment reveals only 60% of users pass the accuracy gate, indicating usage without full competence.
- **Sentiment**: Red — segmented pulse survey data shows strongly positive sentiment among day-shift staff but a cluster of low-response, neutral-scoring results among night-shift staff, consistent with silent resistance rather than genuine satisfaction; follow-up one-on-one interviews (informed by the same technique used to diagnose silent resisters) reveal night-shift anxiety about documentation speed under the new format during high-acuity periods.
- **Risk**: Yellow — the "skill-gap persistence" risk identified at program launch is trending toward high probability given the proficiency gate results, but a mitigation plan (additional targeted coaching) has been proposed and is pending governance approval.
- **Governance**: Yellow — the change governance board has not yet reviewed or approved the proposed additional coaching resource, delaying the risk mitigation.

Applying the minimum-dimension scoring approach, overall program health is rated Red, despite the schedule and budget looking strong in isolation — a result that would have been missed by a status report focused primarily on timeline and budget metrics. The audit findings are escalated to the steering committee, which approves emergency coaching resources for the night shift and a targeted proficiency remediation plan, addressing the issue roughly six months before the original twelve-month completion date rather than only surfacing it at final program closeout.

### Common Pitfalls

- **Auditing only schedule and budget**: the most commonly available and easily quantified dimension is not necessarily the most predictive of long-term program success, particularly for reskilling initiatives where human/behavioral factors frequently determine outcomes.
- **Relying solely on aggregate metrics**: aggregate sentiment or adoption scores can mask significant variation across segments (as in the night-shift example above); segmentation by stakeholder group, shift, location, or tenure is necessary to detect localized problems.
- **Auditing reactively rather than on a defined cadence**: waiting until a problem is already visible defeats the early-detection purpose of a health audit; scheduled audits at phase gates or fixed intervals are more effective at surfacing issues before they compound.
- **No defined action pathway for findings**: an audit that produces a report without a clear governance consumer and decision pathway (see governance bodies and decision rights) risks findings being documented but not acted upon.
- **Confusing usage metrics with competence**: as in the worked example, high usage volume does not guarantee correct or proficient use; proficiency assessment gates are necessary to distinguish the two.

**Related Topics**

- Identifying and Mitigating Change-Related Risks
- Sustaining Change and Preventing Regression
- Governance Bodies and Decision Rights for Change Programs
- Measuring Change Adoption and Proficiency
- Engaging Skeptics, Blockers, and Silent Resisters
- Change Saturation and Portfolio-Level Risk Management
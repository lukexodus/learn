## Identifying Skill and People Constraints

### Background Refresher

The Theory of Constraints (TOC) generalizes beyond physical equipment to any resource that limits system-wide Throughput, including **human skill availability**. A skill constraint exists when a specific competency — not machine-hours, not raw materials — is the resource whose available capacity is at or below the demand placed upon it. Because skill constraints are embedded in people rather than fixed assets, they exhibit distinct identification challenges relative to equipment bottlenecks: skill is not always visible on a capacity utilization report, and can be masked by organizational structure, job titles, or informal work distribution that does not match documented roles.

### Key Points

- A skill constraint is identified the same way any constraint is identified: by finding the point in the workflow where work queues up waiting for a specific competency, regardless of whether that competency maps cleanly to a single job title or org-chart box.
- Skill constraints are frequently **hidden constraints** — masked because the person holding the scarce skill is also formally assigned to unrelated duties, or because the organization has multiple people with the *title* required but only one or two who actually possess the depth of skill the work demands.
- Distinguishing a true skill bottleneck from a **CCR-equivalent** (a skill under a thin capacity margin, at risk of becoming a bottleneck under a shift in project mix or headcount attrition) is as important in people-constraint analysis as it is in equipment-constraint analysis, because the appropriate management response differs (active exploitation and subordination for a true bottleneck skill, versus monitoring and succession planning for a thin-margin CCR skill).

### Diagnostic Signals for Locating a Skill Constraint

1. **Queue-before-person, not queue-before-station**: Track where work-in-progress physically or digitally accumulates waiting for a specific individual's attention or sign-off, rather than waiting for a machine or workstation. If tickets, drawings, code reviews, or approvals consistently pile up ahead of one particular person (or a small identifiable group) across multiple unrelated projects, that person's skill is a strong constraint candidate.
2. **The "only person who can" pattern**: Ask across the organization, informally or via structured interview, "who is the only person who can do X reliably?" for each critical task type. A skill constraint frequently surfaces as an informally acknowledged fact ("only Maria can approve the structural calculations") well before it appears in any formal capacity report.
3. **Escalation funnel analysis**: In tiered support or approval structures, examine which tier or individual receives disproportionate escalations relative to headcount at that tier — the same diagnostic used for identifying a Capacity Constrained Resource in call-center and service contexts, applied here to identify which specific skill category within a tier is actually scarce.
4. **Absence/vacation impact test**: A strong practical indicator of a true skill constraint is the disruption observed when the suspected constraint-holder is unavailable (vacation, illness, attrition) — if system output for a specific work type drops sharply and disproportionately during that person's absence, with no comparable substitute able to absorb the load, the skill is very likely a genuine constraint rather than merely a locally busy individual.
5. **Cross-training coverage matrix**: Build a simple skill-coverage matrix (people × required competencies) and count how many people are certified or experienced enough to perform each critical task at acceptable quality. A competency with a coverage count of one or two, against demand spanning many concurrent projects, is a structural constraint candidate independent of any single individual's current workload level.

### Distinguishing a True Skill Bottleneck from a Thin-Margin Skill CCR

| Signal | True Skill Bottleneck | Skill CCR (thin margin) |
| --- | --- | --- |
| Queue length ahead of the person/skill | Persistent, growing over time | Intermittent, appears only during peak demand or specific project-mix periods |
| Effect of absence/vacation | Severe, immediate work stoppage on dependent tasks | Noticeable strain but generally absorbed without full stoppage |
| Coverage matrix count | Typically one person, no viable backup | Two or a small handful, but all near their own individual capacity limits |
| Appropriate response | Full Five Focusing Steps: Exploit (offload non-core tasks from this person), Subordinate (protect their time), Elevate (hire/train more) | Monitor via a coverage/succession plan; begin cross-training before the margin disappears |

### Example: Diagnosing a Software Engineering Skill Constraint

A software team ships features from multiple squads, but every release is delayed at the code-review stage for a specific subsystem (a legacy payments module) because only one senior engineer, Dana, deeply understands its architecture well enough to approve changes safely.

**Applying the diagnostic signals**:

- *Queue-before-person*: Pull requests touching the payments module consistently wait 3–5x longer for approval than requests touching other modules, regardless of which squad submitted them.
- *"Only person who can"*: Informal team consensus already identifies Dana as the sole reliable reviewer for this module.
- *Absence impact test*: During Dana's two-week vacation, payments-module pull requests queued up entirely rather than being reviewed by anyone else, while other modules' review throughput was unaffected.
- *Coverage matrix*: Exactly one name (Dana) appears in the "can competently review payments module changes" column.

**Conclusion**: This is a true skill bottleneck, not merely a thin-margin CCR, given the severity of the absence-impact signal and the single-point coverage count. The appropriate TOC response sequence is Exploit first (remove any non-review duties from Dana's plate that could be handled by others, and batch payments-module reviews so Dana is not context-switching against interruptions from unrelated requests) before considering Elevate (formally training a second engineer to reviewer-level competency on that subsystem, which — unlike buying an additional machine — takes meaningful calendar time and cannot be "purchased" instantaneously). [Inference: the specific queue-length multiplier and diagnostic pattern described are illustrative of the general method; actual figures in any real organization would need to be measured directly.]

### Diagram: Skill Constraint Identification Workflow (svg_diagram)

```mermaid
flowchart TD
    A["Observe where work queues<br/>ahead of a specific person/skill (svg_diagram)"] --> B{"Is queuing persistent<br/>across multiple projects/periods?"}
    B -->|No, only intermittent| C["Candidate Skill CCR<br/>Monitor and begin cross-training"]
    B -->|Yes, persistent| D["Run absence/vacation impact test"]
    D --> E{"Severe disruption<br/>with no viable substitute?"}
    E -->|No| C
    E -->|Yes| F["Confirmed Skill Bottleneck"]
    F --> G["Exploit: remove non-core tasks,<br/>batch similar work, reduce interruptions"]
    G --> H["Subordinate: schedule all<br/>dependent work around this person's pace"]
    H --> I["Elevate: cross-train a backup<br/>or hire additional skilled staff<br/>(time-lagged, unlike equipment purchase)"]
```

### Why Skill Constraints Are Harder to Elevate Than Equipment Constraints

Elevating an equipment bottleneck is fundamentally a capital-and-lead-time problem: a purchase order and an installation timeline. Elevating a skill bottleneck is fundamentally a **learning-curve problem**: competency in a complex domain (a legacy codebase, a regulatory approval process, a specialized clinical skill) typically cannot be transferred instantaneously regardless of budget, because it depends on cumulative experience, mentorship time from the very person who is already the constraint, and sometimes formal certification timelines outside the organization's control. This asymmetry is a key reason TOC practitioners emphasize the **Exploit** step so heavily for skill constraints specifically — squeezing more effective capacity out of the existing skilled person's time is usually faster and lower-risk than attempting to elevate the constraint by training a replacement, at least in the short term. [Inference: the relative speed of exploitation versus elevation will vary by domain and by how codifiable the skill in question actually is; some skills transfer faster via documentation or shadowing than others.]

### Common Pitfalls in Identifying People Constraints

- **Confusing busyness with constraint status**: A person who appears constantly busy is not necessarily the system constraint; they may simply be poorly organized or handling low-value work, which is a different problem requiring different intervention (task reallocation, not headcount elevation).
- **Misreading org-chart seniority as skill availability**: Job title and tenure do not reliably indicate who actually holds the scarce competency; the coverage-matrix and absence-impact diagnostics above are deliberately structured to surface the *actual* skill holder, who may be a mid-level individual contributor rather than the most senior titled person in the area.
- **Treating a skill constraint as permanent without periodic re-diagnosis**: Skill constraints shift as people are trained, promoted, or leave; the same re-evaluation discipline used for equipment CCR-versus-bottleneck reclassification under changing product mix applies here under changing headcount and cross-training investment.

### Related Topics

- Bottleneck versus Capacity Constrained Resource distinctions, applied to human resources
- Cross-training investment as a form of Elevate under the Five Focusing Steps
- Designing incentive and bonus structures that avoid penalizing the constraint-holder for queue length caused by system-wide demand
- Succession planning as a proactive tool for converting single-point skill bottlenecks into shared CCR-level coverage
- Applying buffer management (green/yellow/yellow/red zones) to track work queued ahead of a scarce-skill individual
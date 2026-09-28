## Post Go Live Review and Lessons Learned

### Overview

The post go-live review is the formal retrospective process conducted after hypercare tapers and the system reaches operational stability, capturing structured insight into what worked, what failed, and what should change — both to close out the current implementation properly and to inform future phases, upgrades, or similar projects elsewhere in the organization.

### Purpose and Positioning in the Implementation Lifecycle

**Key Points**

- Marks the formal transition point from project-team ownership to permanent business ownership, distinct from the operational handoff already occurring through hypercare tapering and sustainment
- Converts the large volume of issue, decision, and experience data accumulated across cutover, go-live, and hypercare (see issue triage and stabilization) into structured, actionable organizational knowledge rather than allowing it to remain scattered across tickets, emails, and individual memory
- Serves a dual audience: immediate value for the current project (closing residual action items, validating benefits realization) and long-term value for the organization (informing subsequent phases in a phased rollout, future system upgrades, or entirely separate future implementations)
- Should be scheduled as a defined milestone with protected time and named participants, not left as an informal, optional activity that risks being deprioritized once daily operational pressure resumes

### Timing Considerations

**Key Points**

- Conducted after sufficient operational stability has been reached to distinguish genuine lessons from hypercare-period noise — commonly aligned with the hypercare exit criteria being met, though a preliminary review immediately after hypercare exit and a deeper review after one or two full business cycles (including a period close) is a common two-stage approach
- Waiting too long risks losing institutional memory as project team members roll off to other assignments or as specific details fade
- Conducting it too early (during active hypercare) risks capturing symptoms rather than root causes, since issues are still being actively triaged and resolved

### Review Scope Dimensions

#### Process and Methodology Review

**Key Points**

- Evaluates the effectiveness of the project methodology itself: requirements gathering, design decisions, testing approach, training delivery methods, and cutover strategy selection (see go-live strategies)
- Distinguishes between issues caused by methodology gaps (e.g., insufficient user acceptance testing scope) versus issues caused by execution gaps within an otherwise sound methodology
- Reviews whether the selected go-live strategy (big bang, phased, parallel, pilot) performed as expected, informing strategy selection for any remaining phases or future projects

#### Technical and Data Review

- Data migration accuracy in retrospect: were reconciliation processes sufficient, and did any data issues surface post-close that pre-cutover validation should have caught
- Configuration decisions that required post-go-live correction, distinguishing genuine defects from decisions that were reasonable at the time but proved suboptimal once exercised under real operating conditions
- Interface and integration performance against expectations, including any issues not anticipated during testing

#### Organizational Change and Adoption Review

**Key Points**

- Effectiveness of training delivery methods and sandbox practice, measured against actual post-go-live proficiency and error patterns rather than solely training completion rates
- Leadership alignment and culture assessment — did the anticipated behavioral and resourcing support materialize as planned, and where did gaps emerge
- Role mapping and job aids accuracy — did the role-to-transaction mapping match actual usage patterns, and were job aids sufficient or did significant gaps require ad hoc supplementation

#### Benefits Realization Assessment

- Comparison of actual outcomes against the original business case metrics (referenced in leadership alignment and culture) — inventory levels, on-time delivery, planning efficiency, or other targeted outcomes
- Distinguishes benefits already realized from those expected to materialize over a longer stabilization horizon, avoiding premature conclusions about project success or failure based on early data alone
- Should be owned jointly by the business sponsor and project team, since benefits realization is ultimately a business outcome, not solely a technical delivery outcome

### Data Sources for the Review

| Source | Insight Provided |
| --- | --- |
| Issue/ticket log from hypercare | Issue type distribution, severity patterns, resolution time trends |
| Adoption metrics dashboard | Usage, data quality, process compliance, business outcome trends |
| Cutover runbook execution log | Actual vs. planned task duration, deviation points, bottlenecks |
| Go/no-go checkpoint records | Which readiness criteria were marginal or required escalation judgment |
| Training completion and assessment data | Correlation between training method and post-go-live proficiency |
| Stakeholder interviews/surveys | Qualitative experience across functional roles and leadership levels |

### Review Process Structure

1. **Data Compilation**: Consolidate quantitative data from the sources above into a structured summary ahead of discussion sessions, avoiding a purely anecdotal retrospective
2. **Functional Area Retrospective Sessions**: Facilitated sessions with each functional area (planning, procurement, shop floor, finance) to capture role-specific experience and issues
3. **Cross-Functional Synthesis Session**: Combine functional findings to identify cross-cutting themes and systemic issues visible only when perspectives are aggregated
4. **Root Cause Categorization**: Classify findings using the same issue-type framework applied during hypercare triage (data, configuration, training, process design, technical) for consistency and comparability
5. **Recommendation Development**: Translate findings into specific, actionable recommendations with named owners, distinguishing immediate fixes from longer-term process or system improvements
6. **Formal Documentation and Distribution**: Produce a structured lessons-learned document distributed to project stakeholders, steering committee, and — critically — any team planning future phases or similar future projects

```mermaid
flowchart TD
    A[Compile Quantitative Data] --> B[Functional Area Retrospective Sessions]
    B --> C[Cross-Functional Synthesis Session]
    C --> D[Root Cause Categorization]
    D --> E[Recommendation Development]
    E --> F[Formal Lessons-Learned Documentation]
    F --> G[Distribute to Steering Committee]
    F --> H[Feed Forward to Next Phase Planning]
    F --> I[Feed Forward to Future Project Knowledge Base]
    G --> J[Close Out Residual Action Items]
```

### Common Lessons-Learned Themes in MRP/ERP Implementations

**Key Points**

- **Data Quality Investment Underestimated**: A recurring finding across many implementations is that data cleansing and validation effort required more time and resource than originally scoped, informing future project estimation
- **Training Method Mismatch for Exception Handling**: Organizations frequently find that eLearning-heavy approaches (see training delivery methods and sandbox practice) under-prepared users for judgment-based exception handling tasks, favoring more instructor-led and sandbox-based methods in subsequent phases
- **Leadership Visibility Gaps**: Departments with weaker leadership alignment and culture consistently show higher post-go-live workaround rates, reinforcing the importance of behavioral leadership sponsorship identified earlier in the project lifecycle
- **Underscoped Sustainment Resourcing**: Support and governance resourcing planned for the project period alone, without adequate provision for the ongoing sustainment phase, is a commonly cited gap once hypercare tapers

### Distinguishing Lessons Learned from Blame Assignment

**Key Points**

- The review's value depends on psychological safety for participants to honestly report what went wrong; a review process perceived as blame-assignment discourages candid input and produces a sanitized, less useful record
- Framing findings around process and system factors ("the cutover runbook underestimated data validation time") rather than individual performance ("the data migration lead was slow") preserves both honesty and constructiveness
- Where individual performance genuinely is a factor, that discussion is appropriately handled through standard management channels separate from the lessons-learned document itself

**Example**

A manufacturer's post go-live review, conducted six weeks after go-live following the first period close, identifies that 60% of Severity 2 hypercare issues traced to just three root causes: incomplete lead-time data migration, insufficient sandbox practice time for the exception-handling module, and inconsistent shop floor completion timing habits carried over from legacy practice. These three findings directly inform the plan for the organization's second-plant phased rollout: an additional two-week data validation pass, an expanded sandbox practice allocation in the training schedule, and an explicit real-time completion policy communicated during that phase's leadership alignment sessions — demonstrating the review's function as a direct input to subsequent phase planning rather than a purely retrospective exercise.

**Conclusion**

The post go-live review and lessons-learned process closes the implementation lifecycle loop, converting accumulated operational experience into structured organizational knowledge. Its value is proportional to the rigor of its data compilation, the psychological safety of its retrospective sessions, and — most importantly — the degree to which its recommendations are actually fed forward into subsequent phases, future projects, or ongoing sustainment planning rather than filed away unused.

**Related Topics**

- Issue Triage and Stabilization
- Adoption Metrics and Sustainment
- Go-Live Strategies: Big Bang, Phased, Parallel, and Pilot
- Leadership Alignment and Culture
- Continuous Improvement and Post-Implementation Audit Cycles
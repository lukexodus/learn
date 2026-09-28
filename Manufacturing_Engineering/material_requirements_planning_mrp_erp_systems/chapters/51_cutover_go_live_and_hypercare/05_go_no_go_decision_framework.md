## Go No Go Decision Framework

### Overview

The go/no-go decision framework is the formal governance structure that determines whether an implementation proceeds to (or through) production go-live at each defined checkpoint, based on predefined, objective readiness criteria rather than subjective judgment or schedule pressure. It is the mechanism that converts cutover risk management from reactive crisis response into structured, accountable decision-making.

### Purpose and Positioning

**Key Points**

- Provides a disciplined alternative to the common failure pattern of proceeding to go-live primarily because a date was committed, rather than because readiness criteria were actually met
- Distributes decision accountability across the functional areas whose data and processes are affected, rather than concentrating go-live risk entirely with the project or IT team
- Creates a documented, auditable record of the readiness assessment and decision rationale, valuable both for post-implementation review and for regulated environments requiring demonstrated due diligence
- Operates at multiple points in the cutover timeline, not solely as a single decision the night before go-live — checkpoints are embedded throughout the cutover runbook

### Governance Structure

#### Decision Authority

| Role | Decision Scope |
| --- | --- |
| Cutover Manager | Recommends go/no-go based on consolidated readiness data; escalates unresolved risks |
| Executive Sponsor | Holds final authority on enterprise-wide go/no-go for major milestones (e.g., big bang cutover) |
| Functional Leads (Planning, Procurement, Finance, Shop Floor) | Certify readiness within their domain; can individually flag a no-go for their area |
| Steering Committee | Reviews escalated risks and cross-functional trade-offs where functional leads disagree |

**Key Points**

- Decision authority is named explicitly in advance, in the cutover plan, to prevent ambiguity or improvised authority claims during a high-stress live event
- A single functional lead's documented no-go on a critical criterion should be sufficient to trigger escalation, even if other areas report full readiness — go-live risk is rarely evenly distributed across functions
- The framework should specify whether a no-go decision applies to the entire cutover scope or can be partially scoped (e.g., proceeding with modules/sites that are ready while deferring a specific phase)

### Readiness Criteria Categories

#### Data Readiness

**Key Points**

- Data migration validation complete with reconciliation counts matching source and target within defined tolerance (commonly zero-tolerance for financial and inventory balances)
- Opening balances and inventory counts finalized and financially signed off
- Backlog transaction re-entry complete for planning-critical items, per freeze period and transaction backlog handling procedures

#### System Readiness

- Production environment configuration validated as matching tested/approved configuration (no unauthorized last-minute changes)
- All required interfaces activated and verified with a test transaction, in the correct sequence
- Initial MRP regeneration executed successfully with exception message volume within an expected, pre-defined range (an abnormally high or low exception count can itself indicate a data or configuration problem)

#### Business Readiness

**Key Points**

- Functional leads confirm operational teams are trained, provisioned with correct security roles, and have completed sandbox practice for their critical transactions
- Support model (hypercare staffing, help desk, escalation paths) is confirmed active and staffed for the go-live window
- Communication to the broader organization regarding go-live status and support channels has been distributed

#### Risk and Contingency Readiness

- Known open defects or issues are catalogued with documented severity and business impact assessment, not simply "pending" without evaluation
- Rollback/contingency procedures are confirmed executable within the available time window, should a no-go decision require reverting
- No unresolved Severity 1 (critical/blocking) defects remain open against go-live criteria

### Go/No-Go Criteria Scorecard Example

| Criterion | Owner | Status | Go/No-Go Impact |
| --- | --- | --- | --- |
| Data migration reconciliation (100% match) | Data Migration Lead | Pass | Hard gate |
| Opening inventory balance finance sign-off | Finance Lead | Pass | Hard gate |
| Initial MRP run exception count within range | MRP Analyst | Pass (312 exceptions, expected 250–400) | Hard gate |
| All Tier-1 interfaces verified | Technical Lead | Pass | Hard gate |
| Planner training completion rate | Training Lead | 94% (2 planners pending) | Soft — escalate, not automatic no-go |
| Severity 1 defects open | QA Lead | 0 open | Hard gate |
| Hypercare staffing confirmed | Cutover Manager | Pass | Hard gate |

**Key Points**

- Distinguishing **hard gate** criteria (any failure automatically triggers no-go) from **soft/escalation** criteria (failure requires risk-based judgment by the decision authority) prevents both false-positive no-go decisions on minor issues and false-positive go decisions on masked critical risk
- The scorecard should be consolidated and reviewed by the full decision-authority group simultaneously, not assessed sequentially by each function in isolation, so trade-offs across criteria are visible before the decision is made

### Decision Process Flow

```mermaid
flowchart TD
    A[Functional Leads Submit Readiness Status] --> B[Cutover Manager Consolidates Scorecard]
    B --> C{Any Hard Gate Criterion Failed?}
    C -->|Yes| D[Automatic No-Go]
    C -->|No| E{Any Soft Criterion Flagged?}
    E -->|Yes| F[Escalate to Steering Committee for Risk Judgment]
    E -->|No| G[Recommend Go]
    F --> H{Committee Decision}
    H -->|Accept Risk| G
    H -->|Reject Risk| D
    G --> I[Executive Sponsor Final Authorization]
    D --> J[Invoke Contingency/Delay Plan]
    I --> K[Go-Live Declaration]
    J --> L[Remediate and Re-Assess at Next Checkpoint]
```

### Timing of Go/No-Go Checkpoints

**Key Points**

- **Pre-Freeze Checkpoint**: Confirms readiness to begin the cutover freeze window at all (training complete, environment ready, communication sent)
- **Post-Migration Checkpoint**: Confirms data migration and reconciliation results before proceeding to interface activation
- **Pre-Go-Live Checkpoint**: The primary, highest-visibility checkpoint immediately before declaring the system open for production transactions
- **Post-Hypercare-Entry Checkpoint** (for phased or pilot strategies): Confirms the completed phase is stable enough to authorize the next phase's cutover to proceed on schedule

### No-Go Contingency Handling

- A documented delay/contingency plan should exist for each hard gate criterion before the cutover begins, not be improvised after a no-go decision — e.g., a data reconciliation failure has a predefined remediation timeline and a decision point for how long delay is tolerable before considering rollback
- No-go decisions should trigger a defined re-assessment cadence (e.g., reconvene the decision group every 4 hours) rather than an open-ended delay without a next decision point
- Communication protocol for a no-go decision should be pre-drafted, since organizational stakeholders (and often external partners/customers for phased or parallel strategies) require prompt, clear notification

**Example**

At the post-migration checkpoint for a phased go-live's second plant, the MRP analyst reports that the initial regeneration produced 890 exception messages against an expected range of 300–450 — a hard-gate criterion failure. Investigation during the escalation window identifies a lead-time field mapping error affecting roughly 15% of purchased items. Because the root cause is identified and correctable within the available contingency window, the steering committee authorizes a 6-hour delay rather than a full no-go, re-running the affected data load and re-validating before the rescheduled go-live declaration — illustrating the framework's role in enabling a proportionate response rather than a binary full-stop decision.

**Conclusion**

The go/no-go decision framework converts cutover risk management from an implicit, pressure-driven judgment call into an explicit, criteria-based, accountable process. Its effectiveness depends on defining hard gate versus soft criteria in advance, naming decision authority unambiguously, and ensuring that a no-go decision has a pre-built contingency path rather than triggering unplanned improvisation.

**Next Steps**

- Cutover Planning and Runbooks
- Rollback Criteria and Contingency Planning
- Data Migration Validation and Reconciliation Procedures
- Initial MRP Run Validation and Exception Review Post-Cutover
- Hypercare Support Model and Escalation Tiering
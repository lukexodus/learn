## Adoption Metrics and Sustainment


### Overview

Adoption metrics and sustainment activities govern the period after go-live where formal project support tapers off and the ERP/MRP system must function as embedded business-as-usual practice. This phase determines whether the designed processes stick or decay back into pre-implementation workarounds.

### Why Sustainment Is a Distinct Discipline

**Key Points**

- Go-live is a milestone, not an endpoint — user proficiency and process discipline typically dip immediately post-cutover before stabilizing
- Without deliberate sustainment, informal workarounds ("shadow processes," spreadsheet shadow systems) re-emerge, eroding data integrity that MRP calculations depend on
- Sustainment shifts ownership from the project team to the permanent business organization (process owners, super users, IT support)
- Absence of sustainment metrics means adoption problems are discovered reactively — via planning errors, inventory discrepancies, or audit findings — rather than proactively

### Categories of Adoption Metrics

#### Usage Metrics

**Key Points**

- Login frequency and active user counts by role, segmented against the full population of provisioned users
- Transaction volume per user compared to expected baseline (e.g., a buyer processing far fewer POs than peers may indicate reliance on a workaround)
- Feature/module utilization rates (e.g., percentage of planners using the exception message dashboard vs. bypassing it)
- Mobile/shop-floor terminal usage rates where applicable to production reporting

#### Data Quality Metrics

**Key Points**

- Item master completeness (percentage of active items with valid lead time, lot size, and safety stock parameters populated)
- BOM and routing accuracy rate, often measured via periodic audit sampling against physical build records
- Open order data integrity: overdue orders not rescheduled, orders with missing or implausible due dates
- Master data change frequency and source (uncontrolled ad hoc edits vs. governed change requests) — a proxy for whether data governance procedures are being followed post-go-live

#### Process Compliance Metrics

**Key Points**

- Percentage of MRP exception messages actioned within defined SLA (e.g., reschedule-in messages resolved within 2 business days)
- Rate of manual overrides to system-recommended planned orders, tracked against policy thresholds
- Transaction "backdoor" indicators: direct database edits, excessive use of generic/miscellaneous item codes, or manual journal entries bypassing standard transaction flow
- Adherence to segregation-of-duties controls (flagged via periodic SoD conflict reports)

#### Outcome / Business Metrics

**Key Points**

- Inventory accuracy (cycle count variance trends)
- On-time delivery performance and schedule adherence, as downstream indicators of planning process integrity
- Planner-to-item ratio and planning workload distribution, indicating whether staffing matches system-driven workload
- Help-desk ticket volume and category trends (declining volume with stable categories suggests successful stabilization; rising volume suggests skill decay or a systemic issue)

### Sustainment Program Components

#### Governance Structure

- **Process Owner Network**: Named individuals accountable for each functional process area post-go-live, distinct from the disbanded project team
- **Super User Program Continuation**: Super users transition from a training role to an ongoing first-line support and continuous-improvement role
- **Steering Committee Cadence**: Periodic (e.g., monthly, tapering to quarterly) review of adoption metrics by leadership, with escalation authority for remediation resourcing

#### Reinforcement Mechanisms

**Key Points**

- Refresher training triggered by metric thresholds (e.g., a role's error rate exceeding a defined ceiling triggers targeted retraining rather than blanket retraining)
- Job aid currency reviews aligned to system configuration changes
- "Office hours" or drop-in support sessions staffed by super users during the stabilization window (typically the first 60–90 days)
- Recognition/incentive programs tied to data quality and compliance metrics, where organizationally appropriate

#### Continuous Improvement Loop

1. Collect adoption metrics on a defined cadence (daily operational, weekly tactical, monthly strategic)
2. Triage deviations: distinguish training gaps, system configuration gaps, and process design gaps
3. Route each deviation type to the appropriate owner (training team, IT/configuration team, or business process owner)
4. Implement corrective action (targeted retraining, job aid update, configuration change, or policy clarification)
5. Re-measure to confirm closure and detect regression

```mermaid
flowchart TD
    A[Collect Adoption Metrics] --> B[Triage Deviation Type]
    B --> C{Root Cause}
    C -->|Knowledge Gap| D[Targeted Refresher Training]
    C -->|System/Config Issue| E[Configuration or Data Fix]
    C -->|Process Design Gap| F[Process Owner Review]
    D --> G[Re-Measure]
    E --> G
    F --> G
    G --> H{Improved?}
    H -->|No| B
    H -->|Yes| I[Update Baseline / Close Item]
```

### Typical Sustainment Timeline

| Phase | Duration Post-Go-Live | Focus |
| --- | --- | --- |
| Hypercare | 0–4 weeks | Daily metric review, on-site super user support, rapid defect triage |
| Stabilization | 1–3 months | Weekly metric review, targeted retraining, workaround elimination |
| Steady-State Sustainment | 3+ months | Monthly/quarterly review, continuous improvement, periodic audits |

**Example**

A discrete manufacturer's stabilization-phase dashboard shows planner exception-message SLA compliance at 62% in week 2, rising to 91% by week 10 after two rounds of targeted retraining for planners with the lowest compliance scores, identified via the usage metrics rather than applied uniformly across the whole planner population.

**Conclusion**

Adoption metrics convert sustainment from a vague aspiration ("make sure people use the system correctly") into a measurable, actionable program. The combination of usage, data quality, process compliance, and business outcome metrics provides early warning of decay before it manifests as planning failures or inventory discrepancies.

**Related Topics**

- Hypercare Support Model and Escalation Tiering
- Data Governance and Master Data Stewardship
- Continuous Improvement and Post-Implementation Audit Cycles
- Change Request Management for Post-Go-Live Configuration Changes
- Super User Network Long-Term Role Definition